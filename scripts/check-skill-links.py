#!/usr/bin/env python3
"""Resolve every link in skill Markdown files against the current tree.

Usage:
  scripts/check-skill-links.py [--root DIR] [--repo NAME] [--layer NAME=DIR ...]
                               [--json] [PATH ...]

PATH (default: skills/) names the skill files or directories to read, relative
to --root (default: this checkout). Two kinds of link are checked:

  * a relative link ([t](../x.md)) is resolved against the file's directory.
    In qou a path under `folio-assistant/<layer>/` or `<layer>/` (the platform
    shim and the root mounts) is looked up in that layer's tree;
  * a link https://github.com/litlfred/<repo>/blob|tree/<main|master>/<path>
    is looked up in <repo>'s tree. A link pinned to a commit sha is skipped:
    it names a file at that commit, which a move later does not break.

A layer's tree comes from --layer NAME=DIR (a checkout or mount on disk;
`git ls-files` when it is a git work tree of that repo, else a directory
walk), and otherwise from `gh api repos/litlfred/NAME/git/trees/main`. Say
which: a mount is the PINNED commit, not main.

For each broken link it prints the file, line, target and, when the target's
basename names exactly one file in the repository the link points into (or,
failing that, in all trees read), that file as the suggested repoint. It never
edits. Links in fenced code blocks and inline code are not links and are
skipped. Exit 0 = no broken link, 1 = at least one.
"""
import argparse
import json
import os
import re
import subprocess
import sys
from posixpath import normpath

LAYERS = ["cat-harness", "cat-harness-tools", "folio-assistant-core", "folio-assistant-sci",
          "bootstrap", "bootstrap-tools"]
LINK = re.compile(r"(?<!!)\[[^\]]*\]\(\s*<?([^)\s>]+)>?(?:\s+\"[^\"]*\")?\s*\)")
GH = re.compile(r"^https?://github\.com/litlfred/([A-Za-z0-9._-]+)/(?:blob|tree)/([^/]+)/(.+)$")


def tree_of_dir(d):
    try:
        top = subprocess.run(["git", "-C", d, "rev-parse", "--show-toplevel"], capture_output=True,
                             text=True, check=True).stdout.strip()
        if os.path.realpath(top) == os.path.realpath(d):
            out = subprocess.run(["git", "-C", d, "ls-files"], capture_output=True, text=True,
                                 check=True).stdout
            return set(out.splitlines())
    except subprocess.CalledProcessError:
        pass
    files = set()
    for base, dirs, names in os.walk(d):
        dirs[:] = [x for x in dirs if x not in (".git", "node_modules")]
        for n in names:
            files.add(os.path.relpath(os.path.join(base, n), d).replace(os.sep, "/"))
    return files


def tree_of_github(repo):
    out = subprocess.run(["gh", "api", f"repos/litlfred/{repo}/git/trees/HEAD?recursive=1",
                          "--jq", ".tree[] | select(.type==\"blob\") | .path"],
                         capture_output=True, text=True)
    if out.returncode != 0:
        return None
    return set(out.stdout.splitlines())


class Trees:
    def __init__(self, layers):
        self.dirs = dict(layers)
        self.cache = {}

    def get(self, repo):
        if repo not in self.cache:
            d = self.dirs.get(repo)
            self.cache[repo] = tree_of_dir(d) if d else tree_of_github(repo)
        return self.cache[repo]


def exists(tree, path):
    if tree is None:
        return None
    path = path.rstrip("/")
    if path in ("", "."):
        return True
    if path in tree:
        return True
    pre = path + "/"
    return any(p.startswith(pre) for p in tree)


def candidates(tree, path):
    if not tree:
        return []
    base = path.rstrip("/").rsplit("/", 1)[-1]
    return sorted(p for p in tree if p.rsplit("/", 1)[-1] == base)


def links(text):
    """(line, target) for each link, with fenced and inline code blanked out first.

    Link text may wrap onto the next line, so the whole file is matched at once."""
    out, fence = [], False
    for line in text.split("\n"):
        if re.match(r"^\s*(```|~~~)", line):
            fence = not fence
            out.append(" " * len(line))
            continue
        out.append(" " * len(line) if fence else re.sub(r"`[^`\n]*`", lambda m: " " * len(m.group(0)), line))
    masked = "\n".join(out)
    for m in LINK.finditer(masked):
        yield masked.count("\n", 0, m.start(1)) + 1, m.group(1)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--root", default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    ap.add_argument("--repo", default="qou", help="name of the repository --root is")
    ap.add_argument("--layer", action="append", default=[], help="NAME=DIR")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("paths", nargs="*", default=["skills"])
    a = ap.parse_args()
    layers = dict(x.split("=", 1) for x in a.layer)
    layers.setdefault(a.repo, a.root)
    trees = Trees(layers)

    files = []
    for p in a.paths:
        ap_ = os.path.join(a.root, p)
        if os.path.isfile(ap_):
            files.append(ap_)
        for base, dirs, names in os.walk(ap_):
            dirs[:] = [x for x in dirs if x not in (".git", "node_modules", "translations")]
            files += [os.path.join(base, n) for n in names if n.endswith(".md")]

    broken, unknown = [], set()
    for f in sorted(set(files)):
        rel_file = os.path.relpath(f, a.root).replace(os.sep, "/")
        with open(f, encoding="utf-8", errors="replace") as fh:
            text = fh.read()
        for line, target in links(text):
            t = target.split("#", 1)[0].split("?", 1)[0]
            if not t or t.startswith(("mailto:", "#")):
                continue
            m = GH.match(t)
            if m:
                repo, ref, path = m.group(1), m.group(2), m.group(3)
                if ref not in ("main", "master", "HEAD"):
                    continue
            elif re.match(r"^[a-z][a-z0-9+.-]*:", t) or t.startswith("/"):
                continue
            else:
                path = normpath(os.path.join(os.path.dirname(rel_file), t))
                if path.startswith("../"):
                    continue
                repo = a.repo
                parts = path.split("/")
                if a.repo == "qou" and parts[0] == "folio-assistant" and len(parts) > 1 and parts[1] in LAYERS:
                    repo, path = parts[1], "/".join(parts[2:])
                elif a.repo == "qou" and parts[0] in LAYERS:
                    repo, path = parts[0], "/".join(parts[1:])
            tree = trees.get(repo)
            ok = exists(tree, path)
            if ok is None:
                unknown.add(repo)
                continue
            if ok:
                continue
            cands = candidates(tree, path)
            where = repo
            if not cands:
                for other in sorted(set(layers) | {a.repo}):
                    if other != repo:
                        c = candidates(trees.get(other), path)
                        cands += [f"{other}:{x}" for x in c]
                where = "any"
            broken.append({"file": rel_file, "line": line, "target": target, "repo": repo,
                           "path": path, "candidates": cands, "searched": where})

    if a.json:
        json.dump({"broken": broken, "unreadable": sorted(unknown)}, sys.stdout, indent=1)
        print()
    else:
        for b in broken:
            c = b["candidates"]
            hint = f"  -> {c[0]}" if len(c) == 1 else (f"  ({len(c)} candidates)" if c else "  (no file of that name)")
            print(f"{b['file']}:{b['line']}: {b['target']}{hint}")
        for r in sorted(unknown):
            print(f"! could not read the tree of {r}; its links were not checked", file=sys.stderr)
        print(f"{len(broken)} broken link(s)", file=sys.stderr)
    return 1 if broken else 0


if __name__ == "__main__":
    sys.exit(main())
