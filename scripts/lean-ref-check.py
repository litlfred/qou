#!/usr/bin/env python3
"""Lean-ref check: every place outside Lean that names a Lean declaration
must name one that exists.

Option A of issue #11069 (owner, 2026-12-03): a schema field or an API
function states the Lean declaration it means, next to itself, and this check
resolves every such name against the Lean sources. A copied Lean name that is
never checked drifts; this check is what keeps the copies honest.

It reads six kinds of reference:

  block      a content block's `lean: { ref: "<pkg>:<Decl>" }` (.ts manifests);
  glossary   the "Lean: <pkg>:<Decl>" sentence in a glossary entry's
             scopeNote, compared with the defining block's lean.ref;
  schema     an `"x-leanRef": "<pkg>:<Decl>"` keyword on a JSON Schema
             property (any *.schema.json under schemas/, tool-defs/, folio/);
  scene      the `lean` name of an object in a qou-scene/v1 file (any *.json
             under schemas/, folio/, crates/ with that `$schema`);
  tag        a `lean-ref: <pkg>:<Decl>` line in a Rust, Python or TypeScript
             comment or docstring, next to the function it describes;
  doc        a backquoted `QOU.X.Y` name in a Rust doc comment that carries no
             tag (reported, so it can be turned into a tag).

It also reads the five other source-link tags agreed on issue #11069 (owner's
tap, 2026-12-04). Each is a bare line of its own in a comment or docstring,
one kind per line:

  defined-in: <block label>         the content block that defines the item
                                    (e.g. `def:mass-identity`)
  term: <glossary id>               a glossary entry (glossary/*.glossary.json)
  cite: <bibtex key>                a references.bib entry
  satisfies: req:<id>#<key>         a cat-harness requirement node; checked when
                                    the platform is mounted, else "unchecked"
  data-ref: qou.library.<entry>.<slug>
                                    a value in library/<entry>/values.json

These resolve to `resolved`, `missing` or `unchecked`. Tags are inherited: a
file-level tag (Rust `//!`, a Python module docstring) covers every item in
the file, a type's tag covers the items of its `impl` blocks or its methods,
and an item may add its own. The coverage report counts the public Rust and
Python API items with no source link at all, own or inherited. It warns and
never fails, also under --strict (owner's tap: the coverage check warns,
never blocks).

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
only on `schema`, `scene` and `tag` references that do not resolve to decl, namespace
or module. Block and glossary drift is reported, never failed, because fixing
it changes content and needs the owner.

Usage:
  python3 scripts/lean-ref-check.py              # summary + test/results/lean-ref-check/report.json
  python3 scripts/lean-ref-check.py --list KIND  # print every reference of KIND that does not resolve
  python3 scripts/lean-ref-check.py --strict     # exit 1 on an unresolved schema/scene/tag reference
  python3 scripts/lean-ref-check.py --coverage   # also list every uncovered public API item
"""
from __future__ import annotations

import argparse
import collections
import json
import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts/lib"))
import mathlib_contrib_src as CONTRIB  # noqa: E402

# Mirrors schemas/lean-packages.ts (LEAN_PACKAGES). Kept here, not parsed out
# of TypeScript, because that file is the registry and this is a reader of it.
PACKAGES = {
    "qou": "folio/quantum-observable-universe",
    "ugb": "folio/unital-groebner-bases",
    "leitner2005": "folio/leitner2005-formal-groups",
    "fothleitner2003": "folio/fothleitner2003-quaternionic-flags",
}
EXTRA_PAPERS = ("folio/speculative-open-problems",)
LOCAL_ROOT_PREFIXES = (
    "QOU",
    "UGB",
    "Leitner2005",
    "FothLeitner2003",
    "MathlibExt",
    "QCalculus",
    "TwistedFrobeniusHopf",
    "ToricConicOpt",
    "CompactQuantumMetrics",
    "HeckeTemperleyLieb",
    "BraidKnotOctonion",
    "ElectricalNetworks",
    "MathlibContrib",
)

DECL_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)*"
    r"(?:(?:private|protected|noncomputable|nonrec|partial|unsafe|scoped)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|class|instance|inductive|axiom|opaque|alias)"
    r"\s+(?:\([^)]*\)\s+)?"  # `instance (priority := low)`
    r"([^\s:({\[]+)"
)
NS_RE = re.compile(r"^\s*namespace\s+(\S+)")
SEC_RE = re.compile(r"^\s*(?:noncomputable\s+)?section\b\s*(\S*)")
END_RE = re.compile(r"^\s*end\b\s*(\S*)")
# Lean block comments can nest; strip them before scanning lines.
BLOCK_COMMENT_RE = re.compile(r"/-.*?-/", re.S)

REF_RE = r"(?:(?:qou|ugb|leitner2005|fothleitner2003):)?[A-Z][A-Za-z0-9_']*(?:\.[A-Za-z0-9_'₀-₉]+)+"
TAG_RE = re.compile(r"lean-ref:\s*(" + REF_RE + r")(?:\s+(defines|computes|approximates))?")
SOURCE_KINDS = ("defined-in", "term", "cite", "satisfies", "data-ref")
# A bare tag line: optional comment leader, `kind: value`, nothing else.
SOURCE_TAG_RE = re.compile(
    r"^\s*(?://[/!]?|#|\*|--)?\s*(" + "|".join(SOURCE_KINDS) + r"):\s*(\S+)\s*$"
)
BIB_KEY_RE = re.compile(r"^@[A-Za-z]+\s*\{\s*([^,\s]+)\s*,", re.M)
DOC_NAME_RE = re.compile(r"`((?:QOU|UGB|Leitner2005|FothLeitner2003|ElectricalNetworks)\.[A-Za-z0-9_.']+)`")
BLOCK_REF_RE = re.compile(
    r"""\blean\s*:\s*\{[^}]*?\bref\s*:\s*["'`]((?<=")[^"\r\n]+(?=")|(?<=')[^'\r\n]+(?=')|(?<=`)[^`\r\n]+(?=`))["'`]""",
    re.S,
)
LABEL_RE = re.compile(
    r"""\blabel\s*:\s*["'`]((?<=")[^"\r\n]+(?=")|(?<=')[^'\r\n]+(?=')|(?<=`)[^`\r\n]+(?=`))["'`]"""
)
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

    def add_file(self, path: Path, lake_root: Path | None, rel: str | None = None) -> None:
        self.files += 1
        if rel is None:
            rel = str(path.relative_to(ROOT)) if ROOT in path.parents else str(path)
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
                # `theorem foo.{u}` declares `foo`; the regex stops at `{`.
                name = m.group(2).rstrip(".")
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
        # Look first: a package may declare names outside its own root
        # namespace (`FormalGroups.FormalGroupLaw`), and those are checkable.
        if name in self.decls:
            return "duplicate" if len(self.decls[name]) > 1 else "decl"
        if not name.startswith(LOCAL_ROOT_PREFIXES):
            return "external"
        if name in self.namespaces:
            return "namespace"
        if name in self.modules:
            return "module"
        if name.rsplit(".", 1)[-1] in self.short:
            return "name-only"
        return "missing"


def build_index() -> Index:
    idx = Index()
    for paper in (*PACKAGES.values(), *EXTRA_PAPERS):
        base = ROOT / paper
        if not base.is_dir():
            continue
        lake_root = base / "lean"
        for f in sorted(base.rglob("*.lean")):
            if "/.lake/" in str(f):
                continue
            idx.add_file(f, lake_root)
    contrib_dir = CONTRIB.source_dir(ROOT)
    for mod, f in sorted(CONTRIB.modules(ROOT).items()):
        rel = str(f.relative_to(ROOT)) if ROOT in f.parents else f"MathlibContrib:{mod}"
        idx.add_file(f, contrib_dir, rel=rel)
    return idx


def block_refs():
    labels, paths = {}, {}
    for paper in (*PACKAGES.values(), *EXTRA_PAPERS):
        base = ROOT / paper
        if not base.is_dir():
            continue
        for f in sorted(base.rglob("*.ts")):
            text = f.read_text(errors="ignore")
            ref = BLOCK_REF_RE.search(text)
            lab = LABEL_RE.search(text)
            if lab:
                labels[lab.group(1)] = ref.group(1) if ref else None
                paths[lab.group(1)] = str(f.relative_to(ROOT))
            if ref:
                yield {"kind": "block", "where": str(f.relative_to(ROOT)), "ref": ref.group(1)}
    block_refs.labels = labels
    block_refs.paths = paths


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


def scene_refs(root=None):
    """The `lean` name of every object in a qou-scene/v1 file."""
    root = root or ROOT
    for top in ("schemas", "folio", "crates"):
        for f in sorted((root / top).rglob("*.json")):
            try:
                text = f.read_text()
                if "qou-scene/v1" not in text:
                    continue
                data = json.loads(text)
            except (OSError, json.JSONDecodeError, UnicodeDecodeError):
                continue
            if not isinstance(data, dict) or data.get("$schema") != "qou-scene/v1":
                continue
            for i, o in enumerate(data.get("objects") or []):
                if isinstance(o, dict) and isinstance(o.get("lean"), str):
                    yield {"kind": "scene", "where": f"{f.relative_to(root)}#/objects/{i}", "ref": o["lean"]}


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
                if m := SOURCE_TAG_RE.match(line):
                    yield {"kind": m.group(1), "where": where, "ref": m.group(2)}
                if not tagged and f.suffix == ".rs" and line.lstrip().startswith("///"):
                    for m in DOC_NAME_RE.finditer(line):
                        if m.group(1) in tagged_refs:
                            continue
                        yield {"kind": "doc", "where": where, "ref": m.group(1)}


class SourceIndex:
    """Resolves the five source-link tag kinds against this repository."""

    def __init__(self, block_paths: dict[str, str]) -> None:
        self.blocks = block_paths
        self.terms: dict[str, str] = {}
        for g in sorted((ROOT / "glossary").glob("*.glossary.json")):
            try:
                for e in json.loads(g.read_text()).get("terms", []):
                    self.terms.setdefault(e.get("id", ""), str(g.relative_to(ROOT)))
            except (json.JSONDecodeError, UnicodeDecodeError):
                continue
        self.bib: dict[str, str] = {}
        for b in [ROOT / "references.bib", *sorted((ROOT / "folio").rglob("*.bib"))]:
            if b.is_file():
                text = b.read_text(errors="ignore")
                for m in BIB_KEY_RE.finditer(text):
                    line = text.count("\n", 0, m.start()) + 1
                    self.bib.setdefault(m.group(1), f"{b.relative_to(ROOT)}:{line}")
        self._values: dict[str, dict | None] = {}
        self._reqs: dict[str, object] = {}
        self.req_dir = self._find_req_dir()

    @staticmethod
    def _find_req_dir() -> Path | None:
        env = os.environ.get("CAT_HARNESS_DIR")
        for base in ([Path(env)] if env else []) + [ROOT / "cat-harness",
                                                    ROOT / "folio-assistant" / "cat-harness",
                                                    ROOT.parent / "cat-harness"]:
            d = base / "skills" / "requirements"
            if d.is_dir():
                return d
        return None

    def _values_of(self, entry: str):
        if entry not in self._values:
            p = ROOT / "library" / entry / "values.json"
            try:
                self._values[entry] = json.loads(p.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                self._values[entry] = None
        return self._values[entry]

    def resolve(self, kind: str, ref: str) -> tuple[str, str | None]:
        """(verdict, repository path the reference points at, if any)."""
        if kind == "defined-in":
            label = ref.split("#")[-1]
            if label in self.blocks:
                return "resolved", self.blocks[label]
            if (ROOT / ref).is_file():
                return "resolved", ref
            return "missing", None
        if kind == "term":
            return ("resolved", self.terms[ref]) if ref in self.terms else ("missing", None)
        if kind == "cite":
            return ("resolved", self.bib[ref]) if ref in self.bib else ("missing", None)
        if kind == "data-ref":
            parts = ref.split(".", 3)
            if len(parts) != 4 or parts[:2] != ["qou", "library"]:
                return "missing", None
            values = self._values_of(parts[2])
            path = f"library/{parts[2]}/values.json"
            return ("resolved", path) if isinstance(values, dict) and parts[3] in values else ("missing", None)
        if kind == "satisfies":
            m = re.fullmatch(r"req:([A-Za-z0-9_.-]+)(?:#([A-Za-z0-9_.-]+))?", ref)
            if not m:
                return "missing", None
            if self.req_dir is None:
                return "unchecked", None
            rid, key = m.group(1), m.group(2)
            f = self.req_dir / f"{rid}.json"
            if not f.is_file():
                return "missing", None
            if key is None:
                return "resolved", None
            if rid not in self._reqs:
                try:
                    self._reqs[rid] = json.loads(f.read_text(encoding="utf-8"))
                except (OSError, ValueError):
                    self._reqs[rid] = None
            found = key in json.dumps(self._reqs[rid]) if self._reqs[rid] is not None else False
            return ("resolved" if found else "missing"), None
        return "missing", None


# ── Coverage: which public API items carry a source link, own or inherited ──

API_ROOTS = (
    # (language, root, package label)
    *(("rust", p, p.parent.name) for p in sorted((ROOT / "crates").glob("*/src"))),
    *(("python", p, p.name) for p in sorted((ROOT / "tools").glob("*/python/*")) if p.is_dir()),
    ("python", ROOT / "qou-mass" / "src" / "qou_mass", "qou_mass"),
    ("python", ROOT / "schemas" / "witness-schema", "witness-schema"),
)
ANY_TAG_RE = re.compile(r"lean-ref:\s*\S|^\s*(?://[/!]?|#|\*|--)?\s*(?:" + "|".join(SOURCE_KINDS) + r"):\s*\S")
RUST_ITEM_RE = re.compile(
    r"^(\s*)pub(?:\([^)]*\))?\s+(?:(?:const|async|unsafe|extern\s+\"[^\"]*\")\s+)*"
    r"(fn|struct|enum|trait|type|const|static|mod|union)\s+([A-Za-z_][A-Za-z0-9_]*)"
)
RUST_IMPL_RE = re.compile(r"^impl\b(?:<[^{]*?>)?\s+(?:[^{]*?\bfor\s+)?([A-Za-z_][A-Za-z0-9_]*)")


def _has_tag(lines) -> bool:
    return any(ANY_TAG_RE.search(l) for l in lines)


def rust_items(path: Path):
    """(name, line, own, inherited) per public item of one Rust file."""
    lines = path.read_text(errors="ignore").splitlines()
    module_tagged = _has_tag(l for l in lines if l.lstrip().startswith("//!"))
    type_tagged: dict[str, bool] = {}
    items = []
    impl_target = None
    depth = 0
    for i, line in enumerate(lines):
        stripped = line.strip()
        if depth == 0 and (m := RUST_IMPL_RE.match(stripped)):
            impl_target = m.group(1)
        if m := RUST_ITEM_RE.match(line):
            j, doc = i - 1, []
            while j >= 0 and (lines[j].lstrip().startswith(("///", "#[")) or not lines[j].strip()):
                if lines[j].lstrip().startswith("///"):
                    doc.append(lines[j])
                elif not lines[j].strip():
                    break
                j -= 1
            own = _has_tag(doc)
            kind, name = m.group(2), m.group(3)
            if kind in ("struct", "enum", "trait", "union", "type"):
                type_tagged[name] = own
            inherited = module_tagged or (depth > 0 and impl_target is not None and type_tagged.get(impl_target, False))
            if kind != "mod":
                items.append((name if depth == 0 or impl_target is None else f"{impl_target}::{name}",
                              i + 1, own, inherited))
        before = depth
        depth = max(0, depth + line.count("{") - line.count("}"))
        if before > 0 and depth == 0:
            impl_target = None
    return items


def python_items(path: Path):
    """(name, line, own, inherited) per public item of one Python module."""
    import ast
    try:
        tree = ast.parse(path.read_text(errors="ignore"))
    except SyntaxError:
        return []
    src = path.read_text(errors="ignore").splitlines()
    exported = None
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(getattr(t, "id", None) == "__all__" for t in node.targets):
            try:
                exported = set(ast.literal_eval(node.value))
            except ValueError:
                pass

    def tagged(node) -> bool:
        doc = (ast.get_docstring(node) or "").splitlines()
        lead = []
        j = node.lineno - 2 - len(getattr(node, "decorator_list", []))
        while j >= 0 and src[j].lstrip().startswith("#"):
            lead.append(src[j])
            j -= 1
        return _has_tag(doc) or _has_tag(lead)

    module_tagged = _has_tag((ast.get_docstring(tree) or "").splitlines())
    items = []
    for node in tree.body:
        if not isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            continue
        public = node.name in exported if exported is not None else not node.name.startswith("_")
        if not public:
            continue
        own = tagged(node)
        items.append((node.name, node.lineno, own, module_tagged))
        if isinstance(node, ast.ClassDef):
            for sub in node.body:
                if isinstance(sub, (ast.FunctionDef, ast.AsyncFunctionDef)) and not sub.name.startswith("_"):
                    items.append((f"{node.name}.{sub.name}", sub.lineno, tagged(sub), module_tagged or own))
    return items


def coverage():
    """Per package: public items, covered by their own tag, covered by inheritance, uncovered."""
    packages, uncovered = [], []
    for lang, root, label in API_ROOTS:
        if not root.is_dir():
            continue
        files = sorted(root.rglob("*.rs" if lang == "rust" else "*.py"))
        n = own_n = inh_n = 0
        for f in files:
            if any(p in f.parts for p in ("tests", "benches", "examples", "bin", "__pycache__")):
                continue
            if lang == "python" and any(p.startswith("_") and p != "__init__.py"
                                        for p in f.relative_to(root).parts):
                continue
            for name, line, own, inherited in (rust_items(f) if lang == "rust" else python_items(f)):
                n += 1
                if own:
                    own_n += 1
                elif inherited:
                    inh_n += 1
                else:
                    uncovered.append({"package": label, "language": lang,
                                      "where": f"{f.relative_to(ROOT)}:{line}", "item": name})
        if n:
            packages.append({"package": label, "language": lang, "items": n,
                             "own": own_n, "inherited": inh_n, "uncovered": n - own_n - inh_n})
    return packages, uncovered


def selftest() -> int:
    import tempfile
    m1 = BLOCK_REF_RE.search('lean: { ref: "qou:QOU.AppendixSurreals.VacuumEpsilon\'", validation: "stub" }')
    assert m1 and m1.group(1) == "qou:QOU.AppendixSurreals.VacuumEpsilon'"
    m2 = BLOCK_REF_RE.search("lean: { ref: 'fothleitner2003:FothLeitner2003.Bruhat.main', validation: 'leanok' }")
    assert m2 and m2.group(1) == "fothleitner2003:FothLeitner2003.Bruhat.main"
    with tempfile.TemporaryDirectory() as td:
        lr = Path(td)
        mf = lr / "MathlibContrib/Algebra/TestMod.lean"
        mf.parent.mkdir(parents=True)
        mf.write_text("namespace QOU.MovedMod\ntheorem pkg_thm.{u} : True := trivial\nend QOU.MovedMod\n")
        ef = lr / "ElectricalNetworks/Kron.lean"
        ef.parent.mkdir(parents=True)
        ef.write_text("namespace ElectricalNetworks\ntheorem schur_eq : True := trivial\nend ElectricalNetworks\n")
        idx = Index()
        idx.add_file(mf, lr, rel="MathlibContrib:MathlibContrib.Algebra.TestMod")
        idx.add_file(ef, lr, rel="folio/quantum-observable-universe/lean/ElectricalNetworks/Kron.lean")
        assert idx.resolve("qou:QOU.MovedMod.pkg_thm") == "decl"
        assert idx.resolve("qou:MathlibContrib.Algebra.TestMod") == "module"
        assert idx.resolve("qou:ElectricalNetworks.schur_eq") == "decl"
        assert idx.resolve("fothleitner2003:FothLeitner2003.Missing") == "missing"
    print("selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--list", metavar="KIND", help="print unresolved references of this kind")
    ap.add_argument("--strict", action="store_true", help="exit 1 on an unresolved schema, scene or tag reference")
    ap.add_argument("--coverage", action="store_true",
                    help="list every public API item with no source link, own or inherited (warn only)")
    ap.add_argument("--out", default="test/results/lean-ref-check/report.json")
    ap.add_argument("--selftest", action="store_true", help="run unit selftests and exit")
    args = ap.parse_args()
    if args.selftest:
        return selftest()

    idx = build_index()
    refs = list(block_refs())
    refs += list(glossary_refs(block_refs.labels))
    refs += list(schema_refs())
    refs += list(scene_refs())
    refs += list(code_refs())
    src_idx = SourceIndex(block_refs.paths)
    for r in refs:
        if r["kind"] in SOURCE_KINDS:
            r["resolves"], target = src_idx.resolve(r["kind"], r["ref"])
            if target:
                r["target"] = target
        else:
            r["resolves"] = idx.resolve(r["ref"])
    cov_packages, cov_uncovered = coverage()

    table = collections.defaultdict(collections.Counter)
    for r in refs:
        table[r["kind"]][r["resolves"]] += 1
    order = ["decl", "duplicate", "namespace", "module", "name-only", "missing", "external"]
    print(f"lean index: {idx.files} files, {len(idx.decls)} declarations, "
          f"{len(idx.namespaces)} namespaces, {len(idx.modules)} modules (source scan, not elaborated)")
    print(f"{'kind':10}" + "".join(f"{c:>11}" for c in order))
    for kind in ("block", "glossary", "schema", "scene", "tag", "doc"):
        print(f"{kind:10}" + "".join(f"{table[kind][c]:>11}" for c in order))
    sorder = ["resolved", "unchecked", "missing"]
    print(f"{'source tag':10}" + "".join(f"{c:>11}" for c in sorder))
    for kind in SOURCE_KINDS:
        print(f"{kind:10}" + "".join(f"{table[kind][c]:>11}" for c in sorder))
    tot = {k: sum(p[k] for p in cov_packages) for k in ("items", "own", "inherited", "uncovered")}
    print(f"coverage (warn only): {tot['items']} public API items in {len(cov_packages)} packages; "
          f"{tot['own']} tagged, {tot['inherited']} inherit a tag, {tot['uncovered']} with no source link")
    gl = [r for r in refs if r["kind"] == "glossary"]
    if gl:
        print(f"glossary Lean name differs from its block's lean.ref: "
              f"{sum(not r['agreesWithBlock'] for r in gl)} of {len(gl)}")

    out = ROOT / args.out
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"$schema": "lean-ref-check/v1", "summary": {k: dict(v) for k, v in table.items()},
                               "references": refs,
                               "coverage": {"packages": cov_packages, "uncovered": cov_uncovered}},
                              indent=1, ensure_ascii=False) + "\n")

    good = {"decl", "duplicate", "namespace", "module", "external", "resolved", "unchecked"}
    if args.list:
        for r in refs:
            if r["kind"] == args.list and (r["resolves"] not in good
                                          or (r["kind"] == "glossary" and not r["agreesWithBlock"])):
                extra = f"  (block: {r['blockRef']})" if r["kind"] == "glossary" else ""
                print(f"{r['resolves']:10} {r['where']}  {r['ref']}{extra}")

    if args.coverage:
        for p in cov_packages:
            print(f"  {p['package']:28} {p['language']:6} {p['items']:5} items  {p['own']:4} own  "
                  f"{p['inherited']:4} inherited  {p['uncovered']:4} uncovered")
        for u in cov_uncovered:
            print(f"no-link    {u['where']}  {u['item']}")

    bad = [r for r in refs if r["kind"] in ("schema", "scene", "tag", *SOURCE_KINDS) and r["resolves"] not in good]
    if args.strict and bad:
        print(f"FAIL: {len(bad)} schema/scene/tag reference(s) do not resolve", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
