#!/usr/bin/env python3
"""Map each Lean declaration in the folio's own sources to the module that declares it.

    python3 scripts/lean-decl-modules.py > decl-modules.json   # {"decls": {name: module}, "modules": [...], "aliases": {name: target}}

Reads every tracked library file of the three Lake packages
(folio/<paper>/lean/**/*.lean, module = its path under the package) and every
content-block sibling (module from scripts/gen-lean-blocks-shadow.py --list).
Every module name is listed too, since a lean.ref may name a module. A
declaration's full name is the enclosing `namespace` stack plus its own
name. The parse is lexical: comments and strings are dropped, and `section`
and `namespace` blocks are tracked by their `end`. It is for linking, so a
name it cannot see is simply absent.

An `alias A := B` declares `A` in the module that holds the alias, so it is
listed under `decls` like any other declaration. Its target is recorded under
`aliases` ({full alias name: full target name}), resolved the way Lean does:
`B` relative to each enclosing namespace, innermost first, then from the root.
A target the parse cannot find is left out of `aliases`.

Used by scripts/lean-doc-links.ts: a block's lean.ref links to the module
named here, so an index links to where the declaration is declared now even
when the published Lean render is older than the sources.
"""
from __future__ import annotations

import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACKAGES = ["quantum-observable-universe", "unital-groebner-bases", "leitner2005-formal-groups"]

DECL = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)\s+)*"
    r"(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom|example)\s+"
    r"(?:\([^)]*\)\s*)?([^\s:({\[]+?)(?=\.\{|[\s:({\[]|$)"
)
NS = re.compile(r"^\s*namespace\s+(\S+)")
SEC = re.compile(r"^\s*(?:noncomputable\s+)?section\b(?:\s+(\S+))?")
END = re.compile(r"^\s*end\b(?:\s+(\S+))?")
ALIAS = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)*(?:protected\s+)?alias\s+([^\s:⟨]+)\s*:=\s*(\S+)")


def strip(src: str) -> str:
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        if depth == 0 and src.startswith("--", i):
            j = src.find("\n", i)
            i = n if j < 0 else j
            continue
        if src.startswith("/-", i):
            depth += 1
            i += 2
            continue
        if depth and src.startswith("-/", i):
            depth -= 1
            i += 2
            continue
        if depth == 0 and src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            i = j + 1
            continue
        if depth == 0 or src[i] == "\n":
            out.append(src[i])
        i += 1
    return "".join(out)


def decls(path: Path, aliases: list[tuple[str, list[str], str]] | None = None) -> list[str]:
    """Full names declared in `path`. Each `alias A := B` is appended to
    `aliases` as (full alias name, enclosing namespace parts, B as written)."""
    try:
        text = strip(path.read_text(encoding="utf-8", errors="replace"))
    except OSError:
        return []
    stack: list[tuple[str, list[str]]] = []  # (kind, namespace parts)
    names: list[str] = []
    for line in text.split("\n"):
        if m := NS.match(line):
            stack.append(("ns", m.group(1).split(".")))
        elif m := SEC.match(line):
            stack.append(("sec", []))
        elif END.match(line):
            if stack:
                stack.pop()
        elif m := DECL.match(line):
            name = m.group(1)
            if name.startswith("_root_."):
                names.append(name[len("_root_."):])
                continue
            prefix = [p for _, parts in stack for p in parts]
            names.append(".".join(prefix + [name]))
        elif m := ALIAS.match(line):
            prefix = [p for _, parts in stack for p in parts]
            full = ".".join(prefix + [m.group(1)])
            names.append(full)
            if aliases is not None:
                aliases.append((full, prefix, m.group(2)))
    return names


def resolve(target: str, prefix: list[str], known: dict[str, str]) -> str | None:
    if target.startswith("_root_."):
        target = target[len("_root_."):]
        return target if target in known else None
    for k in range(len(prefix), -1, -1):
        name = ".".join(prefix[:k] + [target])
        if name in known:
            return name
    return None


def main() -> int:
    include_contrib = "--include-contrib" in sys.argv[1:]
    out: dict[str, str] = {}
    modules: set[str] = set()
    pending: list[tuple[str, list[str], str]] = []
    files = subprocess.run(["git", "ls-files", "-z", "*.lean"], cwd=ROOT, capture_output=True, text=True).stdout.split("\0")
    for paper in PACKAGES:
        base = f"folio/{paper}/lean/"
        for f in files:
            if not f.startswith(base) or "/.lake/" in f or "blocks-shadow/" in f:
                continue
            mod = f[len(base):-len(".lean")].replace("/", ".")
            modules.add(mod)
            for d in decls(ROOT / f, pending):
                out.setdefault(d, mod)
    listing = subprocess.run([sys.executable, "scripts/gen-lean-blocks-shadow.py", "--list"], cwd=ROOT, capture_output=True, text=True).stdout
    for row in listing.splitlines():
        parts = row.split("\t")
        if len(parts) == 3:
            modules.add(parts[1])
            for d in decls(ROOT / parts[2], pending):
                out.setdefault(d, parts[1])
    if include_contrib:
        sys.path.insert(0, str(ROOT / "scripts" / "lib"))
        import mathlib_contrib_src  # noqa: PLC0415
        for mod, path in sorted(mathlib_contrib_src.modules(ROOT).items()):
            modules.add(mod)
            for d in decls(path, pending):
                out.setdefault(d, mod)
    aliases = {}
    for full, prefix, target in pending:
        if (t := resolve(target, prefix, out)) is not None and t != full:
            aliases[full] = t
    json.dump({"decls": out, "modules": sorted(modules), "aliases": aliases}, sys.stdout, sort_keys=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
