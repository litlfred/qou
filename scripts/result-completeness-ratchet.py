#!/usr/bin/env python3
"""Result-completeness ratchet: every result is proved here, a tracked conjecture,
or cited as proved elsewhere, and a result proved here agrees with its Lean.

Owner, 2026-12-07 (issue #13032): *"we need to start putting in a commit check
that a results schema has all of the narrative statement, the narrative proof and
a lean proof and that they are consistent"*; then *"It can't be an explicit gate
because we might not have approved, but in that case, there should be proper
stories and it should be stated as a conjecture or there should be a citation to
an external paper"*; and *"This is for offering, review/post publication QA"*.

THE RULE. Every result block is exactly one of

  (a) PROVED HERE: a theorem / proposition / lemma / corollary with
        statement   a non-empty narrative statement (its `.md`);
        proof       a narrative proof: a `prf:` block (named in `proofs[]` or
                    `prf:<same stem>`) whose `.md` is non-empty, or an inline
                    **Proof.** paragraph in the block's own `.md`;
        lean        a `lean.ref` naming a declaration that exists in the Lean
                    tree (sibling `.lean` or a Lake-tree file declaring it);
      and, in the AGREEMENT tier, a current verdict in its QA report that the
      narrative and the Lean agree (`proof-narrative-lean-equiv` pass from an
      agent or human, hashed against the live `.md`) with no current failure of
      a non-vacuity criterion.
  (b) CONJECTURE: kind conjecture naming tracking work (a `tracking: [...]`
      field or a bean id in the block) or citing the external paper that poses it;
  (c) PROVED ELSEWHERE: a result with a `provedIn` field naming the external
      paper (a bib key) that proves it.

A result that fits none of them is a violation. The two tiers are separate
lists in one baseline (docs/audits/result-completeness-baseline.json, keys
`structural|<paper>|<label>` and `agreement|<paper>|<label>`) that only
shrinks. Keys name the block by its label, not its file path, so a block
moved to another chapter (a git rename) keeps its baseline entry; findings
are still printed with the block's current .ts path.

Built on the existing machinery, not beside it: registered `strict` in
scripts/lean-qa.py, so scripts/strangler-ratchet-diff.py blocks a NEW violation
in the merge queue and the commit hook warns; check-sidecars.sh runs it before a
commit; lean-qa.py --all runs it on main after publication. The QA verdicts are
the ones scripts/qa-block-verdicts.py reads from all three QA stores.

    python3 scripts/result-completeness-ratchet.py --check     # NEW lines, exit 1
    python3 scripts/result-completeness-ratchet.py --report    # backlog by reason
    python3 scripts/result-completeness-ratchet.py --paths a.ts b.md   # authoring
    python3 scripts/result-completeness-ratchet.py --update    # shrink baseline
    python3 scripts/result-completeness-ratchet.py --json OUT  # full findings
    python3 scripts/result-completeness-ratchet.py --selftest

Skill: skills/local/result-completeness.md.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FOLIO = ROOT / "folio"
sys.path.insert(0, str(ROOT / "scripts/lib"))
import mathlib_contrib_src as CONTRIB  # noqa: E402
BASE = ROOT / "docs/audits/result-completeness-baseline.json"

PROVABLE = ("theorem", "lemma", "proposition", "corollary")
KIND_RE = re.compile(r"export\s+default\s+(theorem|lemma|proposition|corollary|conjecture|proof)\s*\(")
LABEL_RE = re.compile(r"\blabel:\s*[\"'`]([^\"'`]+)[\"'`]")
LEAN_REF_RE = re.compile(
    r"""\blean:\s*\{[^}]*?\bref:\s*["'`]((?<=")[^"\r\n]+(?=")|(?<=')[^'\r\n]+(?=')|(?<=`)[^`\r\n]+(?=`))["'`]""",
    re.S,
)
PROOFS_RE = re.compile(r"\bproofs:\s*\[([^\]]*)\]", re.S)
CITES_RE = re.compile(r"\bcites:\s*\[\s*[\"'`][^\"'`]+[\"'`]")
PROVED_IN_RE = re.compile(r"\bprovedIn:\s*(?:\{[^}]*\b(?:cite|key):\s*[\"'`][^\"'`]+[\"'`]|[\"'`][^\"'`]+[\"'`])", re.S)
TRACKING_RE = re.compile(r"\btracking:\s*\[\s*[\"'`][^\"'`]+[\"'`]")
BEAN_RE = re.compile(r"\bqou-[a-z0-9]{4,5}\b")
INLINE_PROOF = re.compile(r"^[ \t]*(?:\*\*|\*|__|_)Proof\b", re.M)
SKIP_DIRS = {"node_modules", "pipeline", "schema", ".lake", "visualizer", "values", "references"}
DECL_RE = re.compile(
    r"^[ \t]*(?:@\[[^\]]*\][ \t]*)?(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)[ \t]+)*"
    r"(?:theorem|lemma|def|abbrev|structure|class|instance|inductive|axiom|opaque|irreducible_def|alias)[ \t]+"
    r"([^\s:(\[{]+)", re.M)
NAMESPACE_RE = re.compile(r"^[ \t]*(?:namespace|section)[ \t]+(\S+)", re.M)

# Agreement tier: the narrative-Lean agreement criterion, and the non-vacuity
# criteria whose current FAIL makes a Lean proof not count.
AGREE = "proof-narrative-lean-equiv"
NONVACUOUS = ("proof-substantive", "proof-no-trivial-true", "proof-no-trivial-skeleton",
              "da-vacuous", "lean-no-definitional-laundering", "proof-no-bare-sorries")
# A heuristic drain stamps `pass` without reading the proof: it is not a verdict
# that the two agree.
HEURISTIC = re.compile(r"heuristic")


def sha12(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()[:12]


def body(path: Path) -> str:
    if not path.exists():
        return ""
    t = path.read_text(errors="ignore")
    t = re.sub(r"\A---\n.*?\n---\n", "", t, flags=re.S)  # front matter
    return t.strip()


def rel(p: Path) -> str:
    return p.relative_to(ROOT).as_posix()


# ── the corpus ───────────────────────────────────────────────────────────────

def blocks(paths: list[Path] | None = None):
    """(ts path, kind, label, ts text) for every mathpaper block under folio/."""
    out = []
    for ts in sorted(FOLIO.rglob("*.ts")):
        if SKIP_DIRS & set(ts.relative_to(FOLIO).parts[:-1]) or ts.name.endswith(".d.ts"):
            continue
        t = ts.read_text(errors="ignore")
        m = KIND_RE.search(t)
        if not m:
            continue
        lab = LABEL_RE.search(t)
        if lab:
            out.append((ts, m.group(1), lab.group(1), t))
    return out


class LeanIndex:
    """Declared names in the Lean tree, for `lean.ref` resolution without Lean."""

    def __init__(self):
        self.by_last: dict[str, list[tuple[set, str]]] = {}
        self.modules: set[str] = set()
        for f in FOLIO.rglob("*.lean"):
            if ".lake" in f.parts:
                continue
            parts = f.with_suffix("").relative_to(FOLIO).parts
            if "lean" in parts:  # a Lake module: <paper>/lean/<Mod/Path>.lean
                self.modules.add(".".join(parts[parts.index("lean") + 1:]))
            t = f.read_text(errors="ignore")
            ns = set()
            for n in NAMESPACE_RE.findall(t):
                ns.update(n.split("."))
            ns.update(f.with_suffix("").relative_to(FOLIO).parts)
            for raw_d in DECL_RE.findall(t):
                d = raw_d.rstrip(".")  # `theorem foo.{u}` stops at `{`, leaving trailing `.`
                if not d:
                    continue
                parts = d.split(".")
                self.by_last.setdefault(parts[-1], []).append((ns | set(parts[:-1]), d))
        # Modules moved to MathlibContrib (epic qou-tcvs) leave only an import shim here.
        for mod, f in CONTRIB.modules(ROOT).items():
            self.modules.add(mod)
            t = f.read_text(errors="ignore")
            ns = set(mod.split("."))
            for n in NAMESPACE_RE.findall(t):
                ns.update(n.split("."))
            for raw_d in DECL_RE.findall(t):
                d = raw_d.rstrip(".")
                if not d:
                    continue
                parts = d.split(".")
                self.by_last.setdefault(parts[-1], []).append((ns | set(parts[:-1]), d))

    def resolves(self, ref: str) -> bool:
        name = ref.split(":", 1)[-1]
        if name in self.modules:  # a ref naming a whole module file
            return True
        parts = [p for p in name.split(".") if p]
        if not parts:
            return False
        for ns, _ in self.by_last.get(parts[-1], []):
            if all(p in ns for p in parts[:-1] if p not in ("QOU", "_root_")):
                return True
        return False


def verdicts(stem: Path) -> list[dict]:
    """Every QA entry for a block across the three stores qa-sweep writes
    (sibling `.qa.json`, test/results/block-qa, test/attestations/block-qa),
    marked FRESH when its `field_hash.md` is the live `.md`'s, as
    scripts/qa-block-verdicts.py does."""
    s = stem.as_posix()
    md = ROOT / f"{s}.md"
    live = sha12(md.read_bytes()) if md.exists() else None
    out = []
    for p in (ROOT / f"{s}.qa.json", ROOT / "test/results/block-qa" / f"{s}.qa.json",
              ROOT / "test/attestations/block-qa" / f"{s}.attestations.json"):
        if not p.exists():
            continue
        try:
            doc = json.loads(p.read_text())
        except (json.JSONDecodeError, UnicodeDecodeError):
            continue
        for crit, arr in (doc.get("criteria") or {}).items():
            for e in arr if isinstance(arr, list) else []:
                if not isinstance(e, dict):
                    continue
                rv = e.get("reviewer") if isinstance(e.get("reviewer"), dict) else {}
                fh = e.get("field_hash") if isinstance(e.get("field_hash"), dict) else {}
                out.append({"criterion": crit, "result": e.get("result"),
                            "freshness": "FRESH" if live and fh.get("md") == live else "STALE",
                            "reviewer_kind": rv.get("kind"), "reviewer_id": str(rv.get("id") or ""),
                            "reviewed_at": str(e.get("reviewed_at") or "")})
    return out


def agreement(ts: Path) -> str | None:
    """None when a current agent/human verdict says narrative and Lean agree and no
    current non-vacuity verdict fails; else the reason."""
    stem = ts.with_suffix("").relative_to(ROOT)
    v = verdicts(stem)
    fresh = [e for e in v if e["freshness"] == "FRESH"]
    # A non-vacuity FAIL counts unless a later agent/human pass of the same
    # criterion supersedes it (the block-qa/v1 "freshest entry wins" convention;
    # a script or heuristic pass never clears an agent's fail). Freshness is
    # keyed on the .md only, so without this a re-reviewed block whose Lean was
    # fixed stays "vacuous" forever.
    def reviewed(e: dict) -> bool:
        return e["reviewer_kind"] in ("agent", "human") and not HEURISTIC.search(e["reviewer_id"] or "")
    for e in fresh:
        if e["criterion"] in NONVACUOUS and e["result"] == "fail" and not any(
                f["criterion"] == e["criterion"] and f["result"] == "pass" and reviewed(f)
                and (f["reviewed_at"] or "") > (e["reviewed_at"] or "") for f in fresh):
            return "vacuous"
    agree = [e for e in v if e["criterion"] == AGREE and e["reviewer_kind"] in ("agent", "human")
             and not HEURISTIC.search(e["reviewer_id"] or "")]
    if not agree:
        return "unreviewed"
    cur = sorted((e for e in agree if e["freshness"] == "FRESH"), key=lambda e: e["reviewed_at"] or "")
    if not cur:
        return "stale"
    return None if cur[-1]["result"] == "pass" else "disagree"


def classify(ts: Path, kind: str, label: str, t: str, prf: dict, lean: LeanIndex, collect):
    """-> (case, structural reasons, agreement reason)."""
    if kind == "conjecture":
        if TRACKING_RE.search(t) or BEAN_RE.search(t) or CITES_RE.search(t):
            return "b", [], None
        return "b", ["conjecture-untracked"], None
    if PROVED_IN_RE.search(t):
        return "c", [], None
    miss = []
    md = body(ts.with_suffix(".md"))
    if not md:
        miss.append("no-statement")
    stem = label.split(":", 1)[-1]
    named = re.findall(r"[\"'`](prf:[^\"'`]+)[\"'`]", (PROOFS_RE.search(t) or [None, ""])[1] or "")
    cands = [p for p in [*named, f"prf:{stem}"] if p in prf]
    if not (any(body(prf[p].with_suffix(".md")) for p in cands) or INLINE_PROOF.search(md)):
        miss.append("no-narrative-proof")
    ref = LEAN_REF_RE.search(t)
    if not ref:
        miss.append("no-lean")
    elif not (ts.with_suffix(".lean").exists() or lean.resolves(ref.group(1))):
        miss.append("lean-unresolved")
    if miss:
        if CITES_RE.search(t):
            miss.append("cites-but-no-provedIn")
        return "-", miss, None
    return "a", [], (agreement(ts) if collect else None)


def bkey(tier: str, ts: Path, label: str) -> str:
    """Baseline key: tier, paper (first folder under folio/) and block label."""
    return f"{tier}|{ts.relative_to(FOLIO).parts[0]}|{label}"


def scan(only: set[str] | None = None, tiers=("structural", "agreement")):
    """Findings keyed by bkey, the case per .ts path, and bkey -> .ts path."""
    bl = blocks()
    prf = {lab: ts for ts, k, lab, _ in bl if k == "proof"}
    lean = LeanIndex()
    collect = "agreement" in tiers
    found, cases, where = {}, {}, {}
    for ts, kind, label, t in bl:
        if kind == "proof":
            continue
        r = rel(ts)
        if only is not None and r not in only:
            continue
        case, miss, agr = classify(ts, kind, label, t, prf, lean, collect)
        cases[r] = (label, case)
        for tier in ("structural", "agreement"):
            where[bkey(tier, ts, label)] = r
        if miss:
            found[bkey("structural", ts, label)] = ",".join(miss)
        if agr:
            found[bkey("agreement", ts, label)] = agr
    return found, cases, where


# ── baseline ─────────────────────────────────────────────────────────────────

def read_base() -> dict:
    """The baseline, with any old path key (<tier>|<.ts path>) read as its label key
    when that file still exists (a key whose file is gone stays as it is and drains)."""
    if not BASE.exists():
        return {}
    out = {}
    for k, v in json.loads(BASE.read_text())["baseline"].items():
        tier, rest = k.split("|", 1)
        if rest.endswith(".ts") and "|" not in rest:
            f = ROOT / rest
            lab = LABEL_RE.search(f.read_text(errors="ignore")) if f.exists() else None
            if lab:
                k = bkey(tier, f, lab.group(1))
        out[k] = v
    return out


def write_base(entries: dict):
    doc = {
        "$comment": "Drain-only baseline of scripts/result-completeness-ratchet.py (issue #13032). "
                    "Keys are <tier>|<paper>|<block label>, so a moved block keeps its entry; values the reason when recorded. "
                    "Shrink with --update; never hand-add an entry.",
        "counts": {t: sum(1 for k in entries if k.startswith(t + "|")) for t in ("structural", "agreement")},
        "baseline": dict(sorted(entries.items())),
    }
    BASE.write_text(json.dumps(doc, indent=1, ensure_ascii=False) + "\n")


def selftest() -> int:
    assert KIND_RE.search('export default proposition({\n label: "prop:x"'), "kind"
    assert PROVED_IN_RE.search('provedIn: { cite: "kassel1995", locator: "Thm X.2.3" },')
    assert PROVED_IN_RE.search('provedIn: "kassel1995",')
    assert not PROVED_IN_RE.search("provedIn: {},")
    assert bkey("agreement", FOLIO / "p/ch/x.ts", "prop:x") == "agreement|p|prop:x"
    assert bkey("agreement", FOLIO / "p/other/x.ts", "prop:x") == bkey("agreement", FOLIO / "p/ch/x.ts", "prop:x")
    assert INLINE_PROOF.search("text\n\n**Proof.** Since ...")
    assert DECL_RE.findall("@[simp] theorem foo.bar : True := trivial\nnoncomputable def baz := 1") == ["foo.bar", "baz"]
    poly_raw = DECL_RE.findall("theorem foo_package.{u, v} : True := trivial")
    assert [d.rstrip(".") for d in poly_raw] == ["foo_package"]
    m_primed = LEAN_REF_RE.search('lean: { ref: "qou:QOU.AppendixSurreals.VacuumEpsilon\'", validation: "stub" }')
    assert m_primed and m_primed.group(1) == "qou:QOU.AppendixSurreals.VacuumEpsilon'"
    m_multi = LEAN_REF_RE.search('lean: {\n  validation: "leanok",\n  ref: "qou:QOU.Aether.unique\'",\n}')
    assert m_multi and m_multi.group(1) == "qou:QOU.Aether.unique'"
    m_single = LEAN_REF_RE.search("lean: { ref: 'qou:QOU.Foo.bar', validation: 'leanok' }")
    assert m_single and m_single.group(1) == "qou:QOU.Foo.bar"
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        tp = Path(td) / "Pkg.lean"
        tp.write_text("namespace QOU.Nuclear\ntheorem belt_package.{u} : True := trivial\ntheorem unique' : True := trivial\nend QOU.Nuclear\n")
        li2 = LeanIndex.__new__(LeanIndex)
        li2.by_last = {}
        li2.modules = set()
        ns = {"QOU", "Nuclear"}
        for raw_d in DECL_RE.findall(tp.read_text()):
            d = raw_d.rstrip(".")
            if d:
                ps = d.split(".")
                li2.by_last.setdefault(ps[-1], []).append((ns | set(ps[:-1]), d))
        assert li2.resolves("qou:QOU.Nuclear.belt_package")
        assert li2.resolves("qou:QOU.Nuclear.unique'")
    li = LeanIndex.__new__(LeanIndex)
    li.by_last = {"unique": [({"QOU", "CategoricalAction"}, "unique")]}
    li.modules = {"QOU.Confinement.TLIsXXZChain"}
    assert li.resolves("qou:QOU.Confinement.TLIsXXZChain")
    assert li.resolves("qou:QOU.CategoricalAction.unique") and not li.resolves("qou:QOU.Other.unique")
    print("selftest ok")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true", help="NEW lines for violations not in the baseline; exit 1")
    ap.add_argument("--report", action="store_true", help="backlog counts by tier and reason")
    ap.add_argument("--paths", nargs="*", help="only these blocks (.ts/.md/.lean/.qa.json paths)")
    ap.add_argument("--update", action="store_true", help="shrink the baseline to what is still violating")
    ap.add_argument("--admit", action="store_true", help="with --update: also add current violations (owner card only)")
    ap.add_argument("--json", metavar="OUT", help="write every finding and case to OUT")
    ap.add_argument("--structural-only", action="store_true", help="skip the agreement tier")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if not any(FOLIO.glob("*/*/*.ts")):
        # Run on an extracted merge-base tree with no content: nothing to report,
        # so strangler-ratchet-diff counts every head finding against the baseline.
        print("result-completeness: no content tree here; skipped")
        return 0
    only = None
    if a.paths is not None:
        only = set()
        for p in a.paths:
            q = Path(p)
            q = (q if q.is_absolute() else ROOT / q).resolve()
            s = re.sub(r"\.(qa\.json|md|lean|ts)$", "", q.as_posix())
            only.add(Path(s + ".ts").relative_to(ROOT).as_posix())
    tiers = ("structural",) if a.structural_only else ("structural", "agreement")
    found, cases, where = scan(only, tiers)
    base = read_base()

    if a.json:
        Path(a.json).write_text(json.dumps({"findings": found, "cases": cases}, indent=1) + "\n")
    if a.update:
        keep = {k: v for k, v in base.items() if k in found}
        if a.admit:
            keep.update(found)
        if only is not None or a.structural_only:
            print("--update needs the whole corpus and both tiers"); return 2
        write_base(keep)
        print(f"baseline: {len(base)} -> {len(keep)}")
        return 0
    new = {k: v for k, v in found.items() if k not in base}
    if a.report or not a.check:
        from collections import Counter
        c = Counter((k.split("|")[0], r) for k, v in found.items() for r in v.split(","))
        n = Counter(case for _, case in cases.values())
        print(f"blocks: {len(cases)}  (a) proved here {n['a']}, (b) conjecture {n['b']}, "
              f"(c) proved elsewhere {n['c']}, none {n['-']}")
        for (tier, r), k in sorted(c.items()):
            print(f"  {tier:10s} {r:24s} {k}")
        print(f"baseline {len(base)}, current {len(found)}, new {len(new)}, "
              f"drained {sum(1 for k in base if k not in found and (only is None or k in where))}")
    for k, v in sorted(new.items()):
        tier = k.split("|", 1)[0]
        print(f"NEW {where[k]} {tier}:{v}")
    if new and a.check:
        print(f"\n{len(new)} result block(s) are not complete and consistent. Each must be "
              "(a) statement + narrative proof + resolving lean.ref with a current agreeing QA verdict, "
              "(b) a conjecture with a bean / tracking[] or a citation, or (c) provedIn an external paper. "
              "Skill: skills/local/result-completeness.md", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
