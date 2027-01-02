#!/usr/bin/env python3
"""Proved-result axiom audit: a result counted as proved here must rest on a
sorry-free, axiom-clean Lean declaration that is a proof, not a definition.

Owner rulings this enforces (docs/coordination/owner-rulings.md):
  2026-11-27  one non-constructive axiom: Lawvere `coev = 0`, the `Coev`
              hypothesis CLASS of QOU/Core/LawvereCut.lean. It is a class, not a
              Lean `axiom`, so a declaration that uses it carries it as a binder
              and `#print axioms` shows only Lean's own three.
  2026-11-28  only Lean that has a human semantic equivalent is permitted
              (checked by scripts/result-completeness-ratchet.py, agreement tier).
  2026-12-07  every result block is proved here, a tracked conjecture, or cited
              as proved elsewhere (issue #13032).

THE GAP THIS CLOSES. result-completeness checks that a proved-here block's
`lean.ref` RESOLVES. It does not check what the name resolves to. A block can
pass it while its `lean.ref`
  * names a `def`/`structure`/`class` (a statement or a definition, not a proof),
  * names a whole module (nothing specific is claimed),
  * names a theorem whose proof is `sorry`, or
  * names a theorem whose import cone contains a `sorry`, a global `axiom`, or a
    `native_decide` (the `Lean.ofReduceBool` axiom).
File-level `grep sorry` is a screen; `#print axioms` is the verdict
(docs/audits/2026-08-07-ov-cone-axiom-audit-overclaim-correction.md). This
script has both tiers.

STATIC TIER (default, no Lean needed; registered `strict` in lean-qa.py). For
every block that result-completeness classes (a) proved here, resolve its
`lean.ref` against the Lean sources (comments and strings stripped) and report:
  ref-is-module      the ref names a whole module, not a declaration
  ref-not-proof      the ref names a def/abbrev/structure/class/inductive/
                     instance/opaque (a Prop-valued `def` is a statement)
  ref-is-axiom       the ref names a Lean `axiom`
  ref-sorry          the declaration's own proof contains a real `sorry`
  cone-sorry         a module in its local import cone has a real `sorry`
  cone-axiom         a module in its local import cone declares a global `axiom`
  cone-native-decide a module in its local import cone uses `native_decide`
A cone-* line is a screen: the declaration may not use the offending item. The
Lean tier settles it.

LEAN TIER (--print-axioms, needs LEAN_PATH; registered `warn`). Runs
`#print axioms` on every resolved declaration and reports
  axioms:<names>     anything beyond propext, Classical.choice, Quot.sound
                     (sorryAx, Lean.ofReduceBool, or a global axiom)
A declaration whose module has no olean, or whose olean lacks the name (a stale
cache), is UNKNOWN and is listed, never PASS. Rebuild the cone and re-run.
A Lean-tier result clears or confirms the static cone-* screen for that block.

Baseline docs/audits/proved-result-axiom-baseline.json is drain-only: keys are
<paper>|<block label>, values the reasons. A NEW key fails --check.

    python3 scripts/proved-result-axiom-audit.py              # report
    python3 scripts/proved-result-axiom-audit.py --check      # NEW findings, exit 1
    python3 scripts/proved-result-axiom-audit.py --update     # shrink the baseline
    python3 scripts/proved-result-axiom-audit.py --json OUT   # every finding
    python3 scripts/proved-result-axiom-audit.py --print-axioms [--limit N]
    python3 scripts/proved-result-axiom-audit.py --selftest

Skill: skills/local/result-completeness.md (§ Axiom-clean Lean).
"""
from __future__ import annotations

import argparse
import importlib.util
import json
import os
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio"
sys.path.insert(0, str(ROOT / "scripts/lib"))
import mathlib_contrib_src as CONTRIB  # noqa: E402

CONTRIB_MOD: dict[Path, str] = {}  # MathlibContrib source file -> module name
BASE = ROOT / "docs/audits/proved-result-axiom-baseline.json"
STD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}

_spec = importlib.util.spec_from_file_location(
    "result_completeness", ROOT / "scripts/result-completeness-ratchet.py")
RC = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(RC)  # type: ignore[union-attr]

KINDS = ("theorem", "lemma", "def", "abbrev", "structure", "class", "instance",
         "inductive", "axiom", "opaque", "irreducible_def", "alias")
PROOF_KINDS = {"theorem", "lemma", "alias"}
HEAD_RE = re.compile(
    r"^[ \t]*(?:@\[[^\]\n]*\][ \t]*)?(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)[ \t]+)*"
    r"(" + "|".join(KINDS) + r")[ \t]+([^\s:(\[]+)", re.M)
NS_RE = re.compile(r"^[ \t]*(namespace|end)[ \t]+(\S+)", re.M)
IMPORT_RE = re.compile(r"^import[ \t]+(\S+)", re.M)
SORRY_RE = re.compile(r"(?<![\w.'])sorry(?![\w'])")
AXIOM_RE = re.compile(r"^[ \t]*(?:private[ \t]+|protected[ \t]+)?axiom[ \t]+(\S+)", re.M)
NATIVE_RE = re.compile(r"(?<![\w.])native_decide(?![\w'])")


def strip(src: str) -> str:
    """Blank `--` comments, nested `/- -/` comments and string literals, keeping
    offsets and newlines so line numbers and spans stay valid."""
    out = list(src)
    i, n, depth = 0, len(src), 0
    while i < n:
        if depth == 0 and src.startswith('"', i):
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            for k in range(i, min(j + 1, n)):
                if out[k] != "\n":
                    out[k] = " "
            i = j + 1
            continue
        if src.startswith("/-", i):
            depth += 1
            out[i] = out[i + 1] = " "
            i += 2
            continue
        if depth and src.startswith("-/", i):
            depth -= 1
            out[i] = out[i + 1] = " "
            i += 2
            continue
        if depth:
            if out[i] != "\n":
                out[i] = " "
            i += 1
            continue
        if src.startswith("--", i):
            while i < n and src[i] != "\n":
                out[i] = " "
                i += 1
            continue
        i += 1
    return "".join(out)


class Decl:
    __slots__ = ("kind", "fqn", "file", "line", "body")

    def __init__(self, kind, fqn, file, line, body):
        self.kind, self.fqn, self.file, self.line, self.body = kind, fqn, file, line, body


class Tree:
    """Every declaration, module and import edge of the Lean sources under folio/."""

    def __init__(self):
        self.by_last: dict[str, list[Decl]] = {}
        self.mod_file: dict[str, Path] = {}
        self.imports: dict[Path, list[str]] = {}
        self.bad: dict[Path, set[str]] = {}  # file -> {"sorry","axiom","native-decide"}
        for f in sorted(FOLIO.rglob("*.lean")):
            if ".lake" in f.parts:
                continue
            parts = f.with_suffix("").relative_to(FOLIO).parts
            if "lean" in parts:
                self.mod_file[".".join(parts[parts.index("lean") + 1:])] = f
            src = strip(f.read_text(errors="ignore"))
            self.imports[f] = IMPORT_RE.findall(src)
            bad = set()
            if SORRY_RE.search(src):
                bad.add("sorry")
            if AXIOM_RE.search(src):
                bad.add("axiom")
            if NATIVE_RE.search(src):
                bad.add("native-decide")
            if bad:
                self.bad[f] = bad
            self._decls(f, src)
        # Modules moved to MathlibContrib (epic qou-tcvs) leave only an import shim here.
        for mod, f in CONTRIB.modules(ROOT).items():
            self.mod_file[mod] = f
            CONTRIB_MOD[f] = mod
            src = strip(f.read_text(errors="ignore"))
            self.imports[f] = IMPORT_RE.findall(src)
            bad = set()
            if SORRY_RE.search(src):
                bad.add("sorry")
            if AXIOM_RE.search(src):
                bad.add("axiom")
            if NATIVE_RE.search(src):
                bad.add("native-decide")
            if bad:
                self.bad[f] = bad
            self._decls(f, src)

    def _decls(self, f: Path, src: str):
        events = [(m.start(), "ns", m) for m in NS_RE.finditer(src)]
        events += [(m.start(), "decl", m) for m in HEAD_RE.finditer(src)]
        events.sort(key=lambda e: e[0])
        heads = [e for e in events if e[1] == "decl"]
        stack: list[str] = []
        hi = 0
        for pos, typ, m in events:
            if typ == "ns":
                if m.group(1) == "namespace":
                    stack.extend(m.group(2).split("."))
                else:
                    k = len(m.group(2).split("."))
                    if stack[-k:] == m.group(2).split("."):
                        del stack[-k:]
                continue
            kind, name = m.group(1), re.sub(r"\.\{[^}]*\}$", "", m.group(2))
            nxt = heads[hi + 1][0] if hi + 1 < len(heads) else len(src)
            hi += 1
            fqn = name[len("_root_."):] if name.startswith("_root_.") else ".".join([*stack, name])
            d = Decl(kind, fqn, f, src.count("\n", 0, pos) + 1, src[m.end():nxt])
            self.by_last.setdefault(fqn.rsplit(".", 1)[-1], []).append(d)

    def resolve(self, ref: str, sibling: Path | None) -> list[Decl]:
        name = ref.split(":", 1)[-1].strip()
        parts = [p for p in name.split(".") if p and p != "_root_"]
        if not parts:
            return []
        cands = self.by_last.get(parts[-1], [])
        exact = [d for d in cands if d.fqn == ".".join(parts)]
        if exact:
            return exact
        # suffix match: the ref may omit or abbreviate an outer namespace
        suf = [d for d in cands if d.fqn.endswith("." + ".".join(parts)) or d.fqn == parts[-1]]
        if sibling is not None:
            sib = [d for d in (suf or cands) if d.file == sibling]
            if sib:
                return sib
        if suf:
            return suf
        loose = [d for d in cands if all(p in d.fqn.split(".") or p == "QOU" for p in parts[:-1])]
        return loose

    def cone(self, f: Path) -> set[Path]:
        seen, todo = {f}, [f]
        while todo:
            for imp in self.imports.get(todo.pop(), []):
                g = self.mod_file.get(imp)
                if g is not None and g not in seen:
                    seen.add(g)
                    todo.append(g)
        return seen

    @staticmethod
    def module_of(f: Path) -> str | None:
        if f in CONTRIB_MOD:
            return CONTRIB_MOD[f]
        parts = f.with_suffix("").relative_to(FOLIO).parts
        return ".".join(parts[parts.index("lean") + 1:]) if "lean" in parts else None


def judge(d: Decl, tree: Tree, cone_cache: dict) -> list[str]:
    out = []
    if d.kind == "axiom":
        out.append("ref-is-axiom")
    elif d.kind not in PROOF_KINDS:
        out.append("ref-not-proof")
    if SORRY_RE.search(d.body):
        out.append("ref-sorry")
    if d.file not in cone_cache:
        hit = set()
        for g in tree.cone(d.file):
            hit |= tree.bad.get(g, set())
        cone_cache[d.file] = hit
    hit = cone_cache[d.file]
    if "sorry" in hit and "ref-sorry" not in out:
        out.append("cone-sorry")
    if "axiom" in hit and d.kind != "axiom":
        out.append("cone-axiom")
    if "native-decide" in hit:
        out.append("cone-native-decide")
    return out


def scan():
    """-> findings {key: reasons}, where {key: .ts path}, resolved {key: [Decl]}, n proved."""
    tree = Tree()
    bl = RC.blocks()
    prf = {lab: ts for ts, k, lab, _ in bl if k == "proof"}
    lean = RC.LeanIndex()
    found, where, resolved, n = {}, {}, {}, 0
    cone_cache: dict = {}
    for ts, kind, label, t in bl:
        if kind == "proof":
            continue
        case, _, _ = RC.classify(ts, kind, label, t, prf, lean, False)
        if case != "a":
            continue
        n += 1
        key = f"{ts.relative_to(FOLIO).parts[0]}|{label}"
        where[key] = RC.rel(ts)
        m = RC.LEAN_REF_RE.search(t)
        ref = m.group(1) if m else ""
        sib = ts.with_suffix(".lean")
        name = ref.split(":", 1)[-1]
        ds = tree.resolve(ref, sib if sib.exists() else None)
        if name in tree.mod_file and not any(d.fqn == name for d in ds):
            # A name that is both a module and a declaration (a theorem `equivalence` in the
            # module `...IsotopeWord.equivalence`) names the declaration.
            found[key] = "ref-is-module"
            continue
        if not ds:
            # result-completeness accepted it via the sibling file alone
            found[key] = "ref-unresolved-decl"
            continue
        resolved[key] = ds
        verdicts = [judge(d, tree, cone_cache) for d in ds]
        best = min(verdicts, key=len)  # any clean candidate clears the block
        if best:
            found[key] = ",".join(best)
    return found, where, resolved, n


def print_axioms(resolved: dict, limit: int | None) -> dict:
    """Run `#print axioms` per declaration; -> {key: reasons}."""
    if not os.environ.get("LEAN_PATH"):
        print("--print-axioms needs LEAN_PATH (source scripts/lean-direct-env.sh)", file=sys.stderr)
        sys.exit(2)
    tree_mod = {}
    jobs = []
    sibling_only: list[str] = []
    for key, ds in sorted(resolved.items()):
        d = ds[0]
        f = d.file
        mod = tree_mod.setdefault(f, Tree.module_of(f))
        if mod:
            jobs.append((key, mod, d.fqn))
        else:
            sibling_only.append(key)
    lp = [Path(x) for x in os.environ["LEAN_PATH"].split(":") if x]

    def built(mod: str) -> bool:
        rel_ = Path(*mod.split(".")).with_suffix(".olean")
        return any((d / rel_).exists() for d in lp)
    unbuilt = sorted({mod for _, mod, _ in jobs if not built(mod)})
    jobs = [j for j in jobs if built(j[1])]
    if sibling_only:
        print(f"UNKNOWN: {len(sibling_only)} declaration(s) live only in a content-block sibling "
              ".lean (not a Lake module); compile the sibling with #print axioms appended",
              file=sys.stderr)
    if unbuilt:
        print(f"UNKNOWN: {len(unbuilt)} module(s) have no olean; build them "
              f"(scripts/lean-build-cone.py) to check their declarations", file=sys.stderr)
    if limit:
        jobs = jobs[:limit]
    print_axioms.checked = len(jobs)  # type: ignore[attr-defined]
    print_axioms.unknown = []  # type: ignore[attr-defined]
    out = {}
    by_mod: dict[str, list] = {}
    for key, mod, fqn in jobs:
        by_mod.setdefault(mod, []).append((key, fqn))
    for mod, items in sorted(by_mod.items()):
        src = f"import {mod}\n" + "".join(f"#print axioms {fqn}\n" for _, fqn in items)
        with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False) as fh:
            fh.write(src)
            tmp = fh.name
        try:
            r = subprocess.run(["lean", tmp], capture_output=True, text=True, timeout=600)
            text = r.stdout + r.stderr
        except subprocess.TimeoutExpired:
            text = "timeout"
        finally:
            os.unlink(tmp)
        for key, fqn in items:
            m = re.search(r"'" + re.escape(fqn) + r"' depends on axioms: \[([^\]]*)\]", text)
            if m:
                ax = {a.strip() for a in m.group(1).split(",") if a.strip()} - STD_AXIOMS
                if ax:
                    out[key] = "axioms:" + "+".join(sorted(ax))
            elif re.search(r"'" + re.escape(fqn) + r"' does not depend on any axioms", text):
                continue
            else:
                # Unknown constant: the olean predates the declaration (stale
                # cache) or the name moved. UNKNOWN, never PASS; not a finding.
                print_axioms.unknown.append(key)  # type: ignore[attr-defined]
    return out


def read_base() -> dict:
    return json.loads(BASE.read_text())["baseline"] if BASE.exists() else {}


def write_base(entries: dict):
    doc = {
        "$comment": "Drain-only baseline of scripts/proved-result-axiom-audit.py. Keys are "
                    "<paper>|<block label>; values the static-tier reasons. Shrink with --update; "
                    "never hand-add an entry.",
        "counts": dict(sorted(Counter(r for v in entries.values() for r in v.split(",")).items())),
        "baseline": dict(sorted(entries.items())),
    }
    BASE.write_text(json.dumps(doc, indent=1, ensure_ascii=False) + "\n")


def selftest() -> int:
    src = ('-- theorem fake : True := sorry\n/- axiom a : False -/\n'
           'namespace A\ntheorem t : 1 = 1 := rfl\ndef s : Prop := "sorry" = "x"\nend A\n'
           'theorem u : 2 = 2 := by\n  sorry\n')
    s = strip(src)
    assert "fake" not in s and "axiom a" not in s and '"sorry"' not in s
    assert len(SORRY_RE.findall(s)) == 1
    assert [m.group(2) for m in HEAD_RE.finditer(s)] == ["t", "s", "u"]
    assert HEAD_RE.search("theorem foo.{u} (x : X) : y := z").group(2) == "foo.{u}"
    assert not AXIOM_RE.search(s)
    assert AXIOM_RE.search("axiom foo : False\n")
    assert not NATIVE_RE.search(strip("-- by native_decide\n"))
    print("selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true", help="NEW findings not in the baseline; exit 1")
    ap.add_argument("--update", action="store_true", help="shrink the baseline to what still fails")
    ap.add_argument("--admit", action="store_true", help="with --update: add current findings (owner card only)")
    ap.add_argument("--json", metavar="OUT")
    ap.add_argument("--print-axioms", action="store_true", help="Lean tier: #print axioms (needs LEAN_PATH)")
    ap.add_argument("--limit", type=int, help="with --print-axioms: first N declarations only")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not any(FOLIO.glob("*/*/*.ts")):
        print("proved-result-axiom: no content tree here; skipped")
        return 0
    found, where, resolved, n = scan()
    if a.print_axioms:
        lean = print_axioms(resolved, a.limit)
        c = Counter(v for v in lean.values())
        print(f"#print axioms on {print_axioms.checked} of {len(resolved)} proved-here declarations "
              "(the rest have no built olean: UNKNOWN, not PASS)")
        for v, k in c.most_common():
            print(f"  {v:40s} {k}")
        unk = print_axioms.unknown  # type: ignore[attr-defined]
        print(f"  {'UNKNOWN (olean lacks the name: stale or renamed)':40s} {len(unk)}")
        for k in unk:
            print(f"UNKNOWN {where[k]}")
        for k, v in sorted(lean.items()):
            print(f"{v:40s} {where[k]}")
        if a.json:
            Path(a.json).write_text(json.dumps(lean, indent=1) + "\n")
        return 1 if lean else 0
    base = read_base()
    if a.json:
        Path(a.json).write_text(json.dumps({"findings": found, "where": where}, indent=1) + "\n")
    if a.update:
        keep = {k: v for k, v in base.items() if k in found}
        if a.admit:
            keep.update(found)
        write_base(keep)
        print(f"baseline: {len(base)} -> {len(keep)}")
        return 0
    new = {k: v for k, v in found.items() if k not in base}
    if not a.check:
        c = Counter(r for v in found.values() for r in v.split(","))
        print(f"proved-here blocks: {n}; with a finding: {len(found)}")
        for r, k in sorted(c.items()):
            print(f"  {r:22s} {k}")
        print(f"baseline {len(base)}, current {len(found)}, new {len(new)}, "
              f"drained {sum(1 for k in base if k not in found)}")
    for k, v in sorted(new.items()):
        print(f"NEW {where[k]} {v}")
    if new and a.check:
        print(f"\n{len(new)} proved-here block(s) rest on Lean that is not a sorry-free, axiom-clean "
              "proof. Point lean.ref at the theorem, close the sorry, or reclassify the block as a "
              "conjecture. Skill: skills/local/result-completeness.md", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
