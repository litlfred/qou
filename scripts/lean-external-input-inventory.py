#!/usr/bin/env python3
"""lean-external-input-inventory: which declarations rest on a published theorem
that Lean assumes as a named hypothesis (bean qou-fpjy).

A cited theorem that is not proved here is carried as a Prop-valued class,
structure or def and passed to the statements that use it as a hypothesis. That
is the right construct, but `#print axioms` cannot show it: a hypothesis is a
binder, not an axiom, so a theorem conditional on Wenzl 1988 and an
unconditional one print the same three axioms. This script reads the binders.

For every carrier it reports the source, whether Lean derives it anywhere, the
declarations whose signature assumes it (directly, or through a structure or
class that bundles it) and the content blocks whose `lean.ref` is one of them.

A Prop carrier counts as an external input when the comment above it holds

  Cited result: <doc-id>#<kind>:<number>    `linked`: the escalation link of
                                            skill cited-result-escalation;
  Ref: [<reference key>] ...                `unlinked`: the source is named but
                                            not the result it states. Counted
                                            for a class or structure only: a def
                                            with a `Ref:` is as a rule a defined
                                            notion, not an assumed theorem.

An unlinked carrier is a candidate to read, not a finding: `Ref:` may only credit
a definition. References to this paper itself and to its own blocks
(`conj:...`) are not external and are ignored.

State of a carrier:
  open       no declaration concludes it: every user is conditional on the source
  reduced    concluded only by declarations that assume another external input
  concluded  some declaration with no external input among its hypotheses
             concludes it. That may be the whole result, a special case or a
             reduction to other hypotheses; read it before saying "proved".

The match is textual, on comment-stripped Lean: a name counts only when its
namespace resolves to the carrier, or it is used by dot notation or `open`, and
the using file imports the carrier's file. It does not see hypotheses hidden in
notation or in an `abbrev`. Report-only: exits 0 unless --check-keys is given and
a reference key or library entry does not resolve.

Usage:
  python3 scripts/lean-external-input-inventory.py [--json OUT] [--md OUT]
      [--linked-only] [--check-keys] [--of DECL]

`--of DECL` prints the external inputs one declaration assumes; quote it beside
`#print axioms DECL`.
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCHEMA = "lean-external-input-inventory/v1"

NAME = r"(?:«[^»]+»|[^\s:({\[⦃,.«]+)(?:\.(?:«[^»]+»|[^\s:({\[⦃,.«]+))*"
RE_DECL = re.compile(
    r"^[ \t]*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|nonrec|unsafe|partial|scoped|local)\s+)*"
    r"(?P<kw>theorem|lemma|def|abbrev|class|structure|instance|inductive|axiom|opaque|example)\b"
    r"(?:[ \t]*\(priority[^)]*\))?(?:\s+(?P<name>" + NAME + r"))?",
    re.M,
)
RE_BREAK = re.compile(
    r"^(?:namespace|section|noncomputable section|end|open|variable|universe|include|omit|set_option|"
    r"attribute|notation|macro|syntax|local|scoped|deriving|export|#\w+)\b", re.M)
RE_SCOPE = re.compile(
    r"^(?P<kw>namespace|(?:noncomputable[ \t]+)?section|end|open|variable|include)\b(?P<rest>(?:.|\n(?=[ \t]))*)", re.M)
RE_TOKEN = re.compile(r"(?<![\w.»])(?:_root_\.)?[^\W\d][\w'!?₀-₉]*(?:\.[^\W\d][\w'!?₀-₉]*)*")
RE_LINK = re.compile(r"Cited result:\s*`?([A-Za-z0-9][A-Za-z0-9._-]{2,80}#[a-z]+:[A-Za-z0-9.-]*[A-Za-z0-9])")
RE_REF = re.compile(r"Ref:\s*\[([A-Za-z0-9_:.+-]+)\]")
RE_IMPORT = re.compile(r"^(?:public\s+)?import\s+(\S+)", re.M)
RE_LEANREF = re.compile(r"\bref:\s*[\"'](?:[a-z0-9]+:)?([^\"']+)[\"']")
RE_LABEL = re.compile(r"\blabel:\s*[\"']([^\"']+)[\"']")
#: Reference records that are this project's own paper, not an external source.
OWN_PAPER = {"leitner2026"}
OPEN, CLOSE = "([{⦃⟨", ")]}⦄⟩"


def strip_comments(t: str) -> str:
    """Blank out comments and strings, keeping every offset and newline."""
    out, i, n, depth = [], 0, len(t), 0
    pat = re.compile(r'/-|-/|--[^\n]*|"(?:\\.|[^"\\])*"', re.S)
    inside = re.compile(r"/-|-/")
    blank = lambda s: re.sub(r"[^\n]", " ", s)  # noqa: E731
    while i < n:
        m = inside.search(t, i) if depth else pat.search(t, i)
        if not m:
            out.append(blank(t[i:]) if depth else t[i:])
            break
        out.append(blank(t[i:m.start()]) if depth else t[i:m.start()])
        s = m.group()
        if s == "/-":
            depth += 1
        elif s == "-/" and depth:
            depth -= 1
        out.append(blank(s))
        i = m.end()
    return "".join(out)


def split_top(s: str, sep: str) -> list[str]:
    """Split `s` at the occurrences of `sep` outside every bracket."""
    parts, depth, last, i = [], 0, 0, 0
    while i < len(s):
        c = s[i]
        if c in OPEN:
            depth += 1
        elif c in CLOSE:
            depth -= 1
        elif depth == 0 and s.startswith(sep, i) and not (sep == ":" and s.startswith(":=", i)):
            parts.append(s[last:i])
            i += len(sep)
            last = i
            continue
        i += 1
    parts.append(s[last:])
    return parts


def head_end(s: str) -> int:
    """Offset at which a declaration's signature ends (`:=`, `where` or `|`)."""
    depth, i = 0, 0
    while i < len(s):
        c = s[i]
        if c in OPEN:
            depth += 1
        elif c in CLOSE:
            depth -= 1
        elif depth == 0:
            if s.startswith(":=", i):
                return i
            if s.startswith("where", i) and not (s[i - 1:i].isalnum() or s[i + 5:i + 6].isalnum()):
                return i
            if c == "|" and s[:i].rstrip(" \t").endswith("\n"):
                return i
        i += 1
    return len(s)


def binders(s: str) -> list[str]:
    """The top-level bracketed groups of a binder list, with their bracket."""
    out, depth, start = [], 0, 0
    for i, c in enumerate(s):
        if c in OPEN:
            if depth == 0:
                start = i
            depth += 1
        elif c in CLOSE:
            depth -= 1
            if depth == 0:
                out.append(s[start:i + 1])
    return out


def tokens(s: str) -> list[str]:
    return RE_TOKEN.findall(s)


class Decl:
    __slots__ = ("file", "line", "kw", "name", "ns", "opens", "hyps", "concl", "bundle", "prop", "comment")


def parse(rel: str, text: str) -> tuple[list[str], list[Decl]]:
    code = strip_comments(text)
    imports = RE_IMPORT.findall(code)
    heads = [m for m in RE_DECL.finditer(code)]
    cuts = sorted({m.start() for m in heads} | {m.start() for m in RE_BREAK.finditer(code)} | {len(code)})
    nxt = dict(zip(cuts, cuts[1:]))
    events = sorted([(m.start(), 0, m) for m in RE_SCOPE.finditer(code)] + [(m.start(), 1, m) for m in heads],
                    key=lambda e: (e[0], e[1]))
    stack: list[dict] = [{"ns": "", "opens": [], "vars": [], "inc": set()}]
    decls = []
    for pos, is_decl, m in events:
        if not is_decl:
            kw, rest = m.group("kw"), m.group("rest").strip()
            if kw == "namespace":
                stack.append({"ns": rest.split()[0] if rest else "", "opens": [], "vars": [], "inc": set()})
            elif kw.endswith("section"):
                stack.append({"ns": "", "opens": [], "vars": [], "inc": set()})
            elif kw == "end":
                if len(stack) > 1:
                    stack.pop()
            elif kw == "open":
                # `open A in` reaches one declaration; keeping it for the scope only widens the match.
                stack[-1]["opens"] += [w for w in re.sub(r"\(.*?\)", "", rest).split() if w not in ("scoped", "in")]
            elif kw == "include":
                stack[-1]["inc"] |= set(rest.split())
            else:
                stack[-1]["vars"] += binders(rest)
            continue
        end = nxt.get(pos, len(code))
        body = code[m.end():end]
        cut = head_end(body)
        sig, rhs = body[:cut], body[cut:]
        parts = split_top(sig, ":")
        left, right = parts[0], ":".join(parts[1:])
        d = Decl()
        d.file, d.line, d.kw = rel, code.count("\n", 0, code.find(m.group("kw"), pos)) + 1, m.group("kw")
        d.ns = ".".join(s["ns"] for s in stack if s["ns"])
        d.opens = [o for s in stack for o in s["opens"]]
        d.name = m.group("name") or f"<{d.kw}@{d.line}>"
        extends = ""
        if d.kw in ("class", "structure") and "extends" in sig:
            extends = sig.split("extends", 1)[1]
            left = left.split("extends", 1)[0]
        d.prop = d.kw in ("class", "structure", "def", "abbrev") and bool(
            re.search(r"(?:→|:|^)\s*Prop\s*$", (sig if d.kw != "def" and d.kw != "abbrev" else ":" + right).rstrip()))
        arrows = split_top(right, "→")
        d.concl = arrows[-1]
        hyps = binders(left) + arrows[:-1]
        used = set(tokens(sig))
        for s in stack:
            for b in s["vars"]:
                named = set(tokens(b[1:-1].split(":", 1)[0])) if ":" in b else set()
                if b[0] == "[" or named & (used | s["inc"]):
                    hyps.append(b)
        d.hyps = hyps
        d.bundle = (extends + "\n" + (rhs if d.kw in ("class", "structure") else "")).strip()
        # The comment that directly precedes the declaration: its doc comment and any `--` lines.
        above = text[:pos].rstrip()
        k = len(above)
        while k:
            chunk = above[:k].rstrip()
            line = chunk[chunk.rfind("\n") + 1:].strip()
            if chunk.endswith("-/"):
                j = chunk.rfind("/-")
                if j < 0 or chunk.startswith("/-!", j):
                    break
                k = j
            elif line.startswith("--") or line.startswith("@["):
                k = chunk.rfind("\n") + 1
            else:
                break
        d.comment = above[k:]
        decls.append(d)
    return imports, decls


def full(d: Decl) -> str:
    if d.name.startswith("_root_."):
        return d.name[7:]
    return f"{d.ns}.{d.name}" if d.ns else d.name


def tracked(*globs: str) -> list[str]:
    return subprocess.run(["git", "-c", "core.quotepath=off", "ls-files", "--", *globs], cwd=ROOT,
                          capture_output=True, text=True, check=True).stdout.splitlines()


def build(linked_only: bool = False, files: dict[str, str] | None = None, ts: dict[str, str] | None = None) -> dict:
    if files is None:
        files = {f: (ROOT / f).read_text(encoding="utf-8") for f in tracked("folio/**/*.lean") if (ROOT / f).is_file()}
    parsed = {f: parse(f, t) for f, t in files.items()}
    module = {re.sub(r"^.*?/lean/", "", f)[:-5].replace("/", "."): f for f in files if "/lean/" in f}
    deps = {f: [module[i.replace("«", "").replace("»", "")] for i in imp if i.replace("«", "").replace("»", "") in module]
            for f, (imp, _) in parsed.items()}
    closure: dict[str, set[str]] = {}

    def reach(f: str) -> set[str]:
        if f not in closure:
            seen, todo = {f}, [f]
            while todo:
                for g in deps[todo.pop()]:
                    if g not in seen:
                        seen.add(g)
                        todo.append(g)
            closure[f] = seen
        return closure[f]

    every = [d for _, ds in parsed.values() for d in ds]
    names: dict[str, list[Decl]] = collections.defaultdict(list)
    for d in every:
        names[full(d)].append(d)

    carriers: dict[tuple[str, str], dict] = {}  # (file, full name) -> record
    for d in every:
        if not d.prop:
            continue
        links, refs = sorted(set(RE_LINK.findall(d.comment))), sorted(
            r for r in set(RE_REF.findall(d.comment)) if r not in OWN_PAPER and ":" not in r)
        if links or (refs and not linked_only and d.kw in ("class", "structure")):
            carriers[(d.file, full(d))] = {
                "name": full(d), "keyword": d.kw, "file": d.file, "line": d.line,
                "marker": "linked" if links else "unlinked", "cited_results": links, "references": refs}

    # short name -> [(key of the thing meant, external inputs it stands for)]
    stands: dict[str, dict[tuple[str, str], set]] = collections.defaultdict(dict)
    for key in carriers:
        stands[key[1].rsplit(".", 1)[-1]][key] = {key}

    def meant(tok: str, d: Decl) -> set:
        """The external inputs a token stands for at declaration `d`."""
        tok = tok.removeprefix("_root_.")
        cands = stands.get(tok.rsplit(".", 1)[-1])
        if not cands:
            return set()
        cands = {k: v for k, v in cands.items() if k[0] in reach(d.file)}
        if not cands:
            return set()
        ns = full(d).split(".")[:-1]
        prefixes = [".".join(ns[:i]) for i in range(len(ns), 0, -1)]
        opened = [f"{p}.{o}" for o in d.opens for p in [*prefixes]] + d.opens
        for p in [*prefixes, "", *opened]:
            q = f"{p}.{tok}" if p else tok
            if any(e.file in reach(d.file) for e in names.get(q, ())):
                return set().union(*(v for k, v in cands.items() if k[1] == q)) if any(k[1] == q for k in cands) else set()
        # Dot notation `h.Carrier` on a local variable: no namespace to resolve.
        if "." in tok:
            return set().union(*cands.values()) if len(cands) == 1 else set()
        return set()

    def mentions(s: str, d: Decl) -> set:
        out = set()
        for t in tokens(s):
            if t.rsplit(".", 1)[-1] in stands:
                out |= meant(t, d)
        return out

    # A structure or class that assumes or bundles an input carries it further.
    bundlers = [d for d in every if d.kw in ("class", "structure")]
    while True:
        grew = False
        for d in bundlers:
            key = (d.file, full(d))
            got = mentions(" ".join(d.hyps) + " " + d.bundle, d) - {key}
            if not got or key in carriers and carriers[key].get("assumes") == sorted(got):
                continue
            if key in carriers:
                carriers[key]["assumes"] = sorted(got)
                got = got | {key}
            slot = stands[key[1].rsplit(".", 1)[-1]]
            if slot.get(key, set()) != got:
                slot[key], grew = got, True
        if not grew:
            break

    blocks: dict[str, list[dict]] = collections.defaultdict(list)
    if ts is None:
        ts = {
            f: (ROOT / f).read_text(encoding="utf-8")
            for f in tracked("folio/quantum-observable-universe/**/*.ts", "folio/meqou-*/**/*.ts")
            if (ROOT / f).is_file()
        }
    for f, t in ts.items():
        lab = RE_LABEL.search(t)
        for r in RE_LEANREF.findall(t):
            blocks[r].append({"label": lab.group(1) if lab else None, "file": f})

    users = collections.defaultdict(list)
    concluded = collections.defaultdict(list)
    for d in every:
        assumed = mentions(" ".join(d.hyps), d)
        if d.kw in ("class", "structure"):
            assumed |= mentions(d.bundle, d)
        assumed.discard((d.file, full(d)))
        if d.kw in ("theorem", "lemma", "instance", "def", "abbrev"):
            head = next(iter(tokens(d.concl)), None)
            for k in (meant(head, d) if head else set()):
                # A `=` or a connective means the conclusion is not the carrier itself; the arrow `=>` of a `fun` argument is neither.
                if (k[1].rsplit(".", 1)[-1] == head.rsplit(".", 1)[-1]) and k not in assumed and not re.search(r"[↔∧∨¬]|=(?!>)", d.concl):
                    concluded[k].append({"name": full(d), "file": d.file, "line": d.line, "conditional": bool(assumed)})
        for k in assumed:
            users[k].append({"name": full(d), "keyword": d.kw, "file": d.file, "line": d.line,
                             "blocks": sorted({b["label"] or b["file"] for b in blocks.get(full(d), ())})})

    rows = []
    for key, c in sorted(carriers.items(), key=lambda kv: (kv[1]["marker"], kv[1]["name"], kv[1]["file"])):
        c["assumes"] = sorted({k[1] for k in c.get("assumes", ())})
        c["concluded_by"] = concluded.get(key, [])
        c["state"] = ("open" if not c["concluded_by"] else
                      "concluded" if any(not x["conditional"] for x in c["concluded_by"]) else "reduced")
        c["used_by"] = sorted(users.get(key, []), key=lambda u: (u["file"], u["line"]))
        c["blocks"] = sorted({b for u in c["used_by"] for b in u["blocks"]})
        rows.append(c)
    return {"$schema": SCHEMA, "lean_files": len(files), "declarations": len(every), "names": set(names),
            "prop_carriers": sum(1 for d in every if d.prop and d.kw in ("class", "structure")), "inputs": rows}


def unresolved_keys(res: dict) -> list[str]:
    known = set()
    for p in (ROOT / "folio/references").glob("*.json"):
        known |= {p.stem, json.loads(p.read_text(encoding="utf-8")).get("id")}
    bad = []
    for c in res["inputs"]:
        bad += [f"{c['file']}:{c['line']} {c['name']}: no reference record `{k}`" for k in c["references"] if k not in known]
        bad += [f"{c['file']}:{c['line']} {c['name']}: no library entry `{i.split('#')[0]}`"
                for i in c["cited_results"] if not (ROOT / "library" / i.split("#")[0]).is_dir()]
    return bad


def markdown(res: dict) -> str:
    out = ["| Hypothesis | Source | State | Declarations assuming it | Content blocks |", "|---|---|---|---|---|"]
    for c in res["inputs"]:
        src = ", ".join(c["cited_results"] or [f"[{r}]" for r in c["references"]])
        out.append(f"| `{c['name']}` | {src} | {c['state']} | {len(c['used_by'])} | {', '.join(c['blocks']) or 'none'} |")
    return "\n".join(out) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--json", type=Path)
    ap.add_argument("--md", type=Path)
    ap.add_argument("--linked-only", action="store_true")
    ap.add_argument("--check-keys", action="store_true")
    ap.add_argument("--of", metavar="DECL")
    a = ap.parse_args()
    res = build(a.linked_only)
    declared = res.pop("names")
    if a.of:
        if a.of not in declared:
            print(f"{a.of}: no such declaration (give the full name)")
            return 1
        hits = [c for c in res["inputs"] if any(u["name"] == a.of for u in c["used_by"])]
        for c in hits:
            print(f"{a.of} assumes {c['name']} ({', '.join(c['cited_results'] or c['references'])}; {c['state']})")
        if not hits:
            print(f"{a.of}: no external input found in its signature")
        return 0
    if a.json:
        a.json.write_text(json.dumps(res, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    if a.md:
        a.md.write_text(markdown(res), encoding="utf-8")
    n = collections.Counter((c["marker"], c["state"]) for c in res["inputs"])
    print(f"{len(res['inputs'])} external inputs in {res['lean_files']} Lean files: "
          + ", ".join(f"{v} {m} {s}" for (m, s), v in sorted(n.items())))
    for c in res["inputs"]:
        if c["state"] != "concluded" and c["used_by"]:
            print(f"  {c['state']:9} {c['name']}: {len(c['used_by'])} declarations, {len(c['blocks'])} blocks")
    bad = unresolved_keys(res)
    for b in bad:
        print("unresolved: " + b)
    return 1 if bad and a.check_keys else 0


if __name__ == "__main__":
    sys.exit(main())
