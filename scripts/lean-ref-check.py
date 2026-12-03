#!/usr/bin/env python3
"""Lean-ref check: every place outside Lean that names a Lean declaration
must name one that exists.

Option A of issue #11069 (owner, 2026-12-03): a schema field or an API
function states the Lean declaration it means, next to itself, and this check
resolves every such name against the Lean sources. A copied Lean name that is
never checked drifts; this check is what keeps the copies honest.

It reads five kinds of reference:

  block      a content block's `lean: { ref: "<pkg>:<Decl>" }` (.ts manifests);
  glossary   the "Lean: <pkg>:<Decl>" sentence in a glossary entry's
             scopeNote, compared with the defining block's lean.ref;
  schema     an `"x-leanRef": "<pkg>:<Decl>"` keyword on a JSON Schema
             property (any *.schema.json under schemas/, tool-defs/, folio/);
  tag        a `lean-ref: <pkg>:<Decl>` line in a Rust, Python or TypeScript
             comment or docstring, next to the function it describes;
  doc        a backquoted `QOU.X.Y` name in a Rust doc comment that carries no
             tag (reported, so it can be turned into a tag).

Each reference resolves to one of:

  decl       a declaration with exactly that full name;
  duplicate  a declaration with that full name, defined in more than one file;
  namespace  a namespace (coarser than a declaration);
  module     a module path, i.e. a .lean file (coarser still);
  name-only  only the last component exists somewhere, under another prefix;
  missing    nothing matches;
  external   a Mathlib or other non-package name (not checked here).

The index is built by reading .lean sources with a namespace stack, not by
elaborating them, so it can miss a name produced by a macro or by `export`.
A real Lean environment (doc-gen4 declaration data) is the stronger index and
can replace `build_index` without changing anything else.

The check is advisory: it exits 0 unless --strict is given, and then fails
only on `schema` and `tag` references that do not resolve to decl, namespace
or module. Block and glossary drift is reported, never failed, because fixing
it changes content and needs the owner.

Usage:
  python3 scripts/lean-ref-check.py              # summary + test/results/lean-ref-check/report.json
  python3 scripts/lean-ref-check.py --list KIND  # print every reference of KIND that does not resolve
  python3 scripts/lean-ref-check.py --strict     # exit 1 on an unresolved schema/tag reference
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# Mirrors schemas/lean-packages.ts (LEAN_PACKAGES). Kept here, not parsed out
# of TypeScript, because that file is the registry and this is a reader of it.
PACKAGES = {
    "qou": "folio/quantum-observable-universe",
    "ugb": "folio/unital-groebner-bases",
    "leitner2005": "folio/leitner2005-formal-groups",
}

DECL_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*"
    r"(?:(?:private|protected|noncomputable|nonrec|partial|unsafe|scoped)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|class|instance|inductive|axiom|opaque)"
    r"\s+(?:\([^)]*\)\s+)?"  # `instance (priority := low)`
    r"([^\s:({\[]+)"
)
NS_RE = re.compile(r"^\s*namespace\s+(\S+)")
SEC_RE = re.compile(r"^\s*(?:noncomputable\s+)?section\b\s*(\S*)")
END_RE = re.compile(r"^\s*end\b\s*(\S*)")
# Lean block comments can nest; strip them before scanning lines.
BLOCK_COMMENT_RE = re.compile(r"/-.*?-/", re.S)

REF_RE = r"(?:(?:qou|ugb|leitner2005):)?[A-Z][A-Za-z0-9_']*(?:\.[A-Za-z0-9_'₀-₉]+)+"
TAG_RE = re.compile(r"lean-ref:\s*(" + REF_RE + r")(?:\s+(defines|computes|approximates))?")
DOC_NAME_RE = re.compile(r"`((?:QOU|UGB|Leitner2005)\.[A-Za-z0-9_.']+)`")
BLOCK_REF_RE = re.compile(r'lean\s*:\s*\{[^}]*?ref\s*:\s*"([^"]+)"', re.S)
LABEL_RE = re.compile(r'label\s*:\s*"([^"]+)"')
SCOPE_LEAN_RE = re.compile(r"Lean: (\S+?)\.?$")


def strip_comments(text: str) -> str:
    # Repeat so a nested /- /- -/ -/ collapses from the inside out.
    prev = None
    while prev != text:
        prev, text = text, BLOCK_COMMENT_RE.sub(" ", text)
    return re.sub(r"--.*", "", text)


class Index:
    def __init__(self) -> None:
        self.decls: dict[str, set[str]] = collections.defaultdict(set)
        self.namespaces: set[str] = set()
        self.modules: set[str] = set()
        self.short: dict[str, set[str]] = collections.defaultdict(set)
        self.files = 0

    def add_file(self, path: Path, lake_root: Path | None) -> None:
        self.files += 1
        rel = str(path.relative_to(ROOT))
        if lake_root is not None and lake_root in path.parents:
            mod = str(path.relative_to(lake_root).with_suffix("")).replace("/", ".")
            self.modules.add(mod)
        stack: list[tuple[str, list[str]]] = []  # (kind, namespace parts)
        for line in strip_comments(path.read_text(errors="ignore")).splitlines():
            if m := NS_RE.match(line):
                parts = m.group(1).split(".")
                stack.append(("ns", parts))
                prefix = [p for _, ps in stack for p in ps]
                for i in range(1, len(prefix) + 1):
                    self.namespaces.add(".".join(prefix[:i]))
                continue
            if m := SEC_RE.match(line):
                stack.append(("sec", []))
                continue
            if m := END_RE.match(line):
                if stack:
                    stack.pop()
                continue
            if m := DECL_RE.match(line):
                name = m.group(2)
                if name.startswith("_root_."):
                    full = name[len("_root_."):]
                else:
                    prefix = [p for _, ps in stack for p in ps]
                    full = ".".join(prefix + [name]) if prefix else name
                self.decls[full].add(rel)
                self.short[full.rsplit(".", 1)[-1]].add(full)

    def resolve(self, ref: str) -> str:
        pkg, sep, name = ref.partition(":")
        if not sep:
            name = ref
        elif pkg not in PACKAGES:
            return "external"
        if not name.startswith(("QOU", "UGB", "Leitner2005", "HeckeTemperleyLieb", "MathlibExt")):
            return "external"
        if name in self.decls:
            return "duplicate" if len(self.decls[name]) > 1 else "decl"
        if name in self.namespaces:
            return "namespace"
        if name in self.modules:
            return "module"
        if name.rsplit(".", 1)[-1] in self.short:
            return "name-only"
        return "missing"


def build_index() -> Index:
    idx = Index()
    for paper in PACKAGES.values():
        base = ROOT / paper
        lake_root = base / "lean"
        for f in sorted(base.rglob("*.lean")):
            if "/.lake/" in str(f):
                continue
            idx.add_file(f, lake_root)
    return idx


def block_refs():
    labels = {}
    for paper in PACKAGES.values():
        for f in sorted((ROOT / paper).rglob("*.ts")):
            text = f.read_text(errors="ignore")
            ref = BLOCK_REF_RE.search(text)
            lab = LABEL_RE.search(text)
            if lab:
                labels[lab.group(1)] = ref.group(1) if ref else None
            if ref:
                yield {"kind": "block", "where": str(f.relative_to(ROOT)), "ref": ref.group(1)}
    block_refs.labels = labels


def glossary_refs(labels):
    for g in sorted((ROOT / "glossary").glob("*.glossary.json")):
        for e in json.loads(g.read_text()).get("terms", []):
            m = SCOPE_LEAN_RE.search(e.get("scopeNote", ""))
            if not m:
                continue
            block = labels.get(e.get("source", "").split("#")[-1])
            yield {
                "kind": "glossary",
                "where": f"{g.relative_to(ROOT)}#{e['id']}",
                "ref": m.group(1),
                "blockRef": block,
                "agreesWithBlock": block == m.group(1),
            }


def schema_refs():
    def walk(node, ptr):
        if isinstance(node, dict):
            if isinstance(node.get("x-leanRef"), str):
                yield ptr or "/", node["x-leanRef"], node.get("x-leanRole")
            for k, v in node.items():
                yield from walk(v, f"{ptr}/{k}")
        elif isinstance(node, list):
            for i, v in enumerate(node):
                yield from walk(v, f"{ptr}/{i}")

    for top in ("schemas", "tool-defs", "folio"):
        for f in sorted((ROOT / top).rglob("*.schema.json")):
            try:
                data = json.loads(f.read_text())
            except (json.JSONDecodeError, UnicodeDecodeError):
                continue
            for ptr, ref, role in walk(data, ""):
                yield {"kind": "schema", "where": f"{f.relative_to(ROOT)}#{ptr}", "ref": ref, "role": role}


CODE_DIRS = ("crates", "tools", "qou-mass", "computations", "scripts", "schemas")
CODE_EXT = {".rs", ".py", ".ts"}


def code_refs():
    for top in CODE_DIRS:
        for f in sorted((ROOT / top).rglob("*")):
            if f.suffix not in CODE_EXT or not f.is_file():
                continue
            if any(p in f.parts for p in ("node_modules", "target", ".lake", "__pycache__")):
                continue
            if f.name == Path(__file__).name:
                continue
            lines = f.read_text(errors="ignore").splitlines()
            # A doc name already carried by a tag in the same file is not reported twice.
            tagged_refs = {m.group(1).partition(":")[2] or m.group(1)
                           for line in lines for m in TAG_RE.finditer(line)}
            for n, line in enumerate(lines, 1):
                where = f"{f.relative_to(ROOT)}:{n}"
                tagged = False
                for m in TAG_RE.finditer(line):
                    tagged = True
                    yield {"kind": "tag", "where": where, "ref": m.group(1), "role": m.group(2)}
                if not tagged and f.suffix == ".rs" and line.lstrip().startswith("///"):
                    for m in DOC_NAME_RE.finditer(line):
                        if m.group(1) in tagged_refs:
                            continue
                        yield {"kind": "doc", "where": where, "ref": m.group(1)}


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--list", metavar="KIND", help="print unresolved references of this kind")
    ap.add_argument("--strict", action="store_true", help="exit 1 on an unresolved schema or tag reference")
    ap.add_argument("--out", default="test/results/lean-ref-check/report.json")
    args = ap.parse_args()

    idx = build_index()
    refs = list(block_refs())
    refs += list(glossary_refs(block_refs.labels))
    refs += list(schema_refs())
    refs += list(code_refs())
    for r in refs:
        r["resolves"] = idx.resolve(r["ref"])

    table = collections.defaultdict(collections.Counter)
    for r in refs:
        table[r["kind"]][r["resolves"]] += 1
    order = ["decl", "duplicate", "namespace", "module", "name-only", "missing", "external"]
    print(f"lean index: {idx.files} files, {len(idx.decls)} declarations, "
          f"{len(idx.namespaces)} namespaces, {len(idx.modules)} modules (source scan, not elaborated)")
    print(f"{'kind':10}" + "".join(f"{c:>11}" for c in order))
    for kind in ("block", "glossary", "schema", "tag", "doc"):
        print(f"{kind:10}" + "".join(f"{table[kind][c]:>11}" for c in order))
    gl = [r for r in refs if r["kind"] == "glossary"]
    if gl:
        print(f"glossary Lean name differs from its block's lean.ref: "
              f"{sum(not r['agreesWithBlock'] for r in gl)} of {len(gl)}")

    out = ROOT / args.out
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"$schema": "lean-ref-check/v1", "summary": {k: dict(v) for k, v in table.items()},
                               "references": refs}, indent=1, ensure_ascii=False) + "\n")

    good = {"decl", "duplicate", "namespace", "module", "external"}
    if args.list:
        for r in refs:
            if r["kind"] == args.list and (r["resolves"] not in good
                                          or (r["kind"] == "glossary" and not r["agreesWithBlock"])):
                extra = f"  (block: {r['blockRef']})" if r["kind"] == "glossary" else ""
                print(f"{r['resolves']:10} {r['where']}  {r['ref']}{extra}")

    bad = [r for r in refs if r["kind"] in ("schema", "tag") and r["resolves"] not in good]
    if args.strict and bad:
        print(f"FAIL: {len(bad)} schema/tag reference(s) do not resolve", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
