#!/usr/bin/env python3
"""Which level does each content block need: braiding, duals, observability, or transcription?

Owner, 2026-12-29: "not just week and strong, but all defintions", "and what needs observability
axioms?", "(should be QA checks for all these on content blocks)". Epic qou-x2v3.

Two questions, answered in two ways.

1. DEFINITIONS are read. `docs/audits/definition-level-verdicts.json` holds one entry for each
   `def:` and `ident:` block:

     now            the level of the definition as the page words it
     earliest       the earliest level at which the same object can be defined, with a reason when
                    it differs from `now`
     observability  the observability axiom that is used, or `none`
     unused         true if the page assumes a whole observable universe and uses no axiom that
                    distinguishes it from a quantum universe
     sha            the page that was read; the entry expires when the page changes

   Levels:
     braid          braid words, links and labels on them
     category       a braided or balanced monoidal category, or less
     duals          duals, a trace, a ribbon structure
     strands        a named strand with its volume form (V, W)
     aether         the object A and its calculus (the quantum-universe axioms)
     ring           commutative algebra over End(1) with a unit q: Hecke, skein, q-integers
     observability  states or uses an observability axiom itself
     transcription  the functor tau, weights, SU_q(2), SU_q(3), or a module of theirs
     geometry       a surface, a manifold, the real or complex numbers
     input          a measured value, or an identification with physics
     classical      general mathematics with no universe in it

2. EVERY RESULT WITH LEAN is compared with its Lean. The Lean says what the proof assumes, so a
   page that assumes more is a candidate for a pullback:

     axioms-not-in-lean   the page assumes a quantum observable universe; the Lean file it cites
                          never mentions one
     tau-not-in-lean      the page speaks of the transcription functor, a fibre functor or SU_q(2);
                          the Lean file it cites has no module, matrix or field (stage T0 to T2 of
                          `pre-transcription-audit.py`)

   These are reasons to read, not verdicts: the Lean may prove only part of the page.

Modes:
  --summary          totals (default)
  --list CLASS       the blocks of one class: `earlier`, `unused`, `axioms-not-in-lean`,
                     `tau-not-in-lean`
  --check            fail on a definition with no entry or an expired one, on a malformed entry, and
                     on a block that is not in `docs/audits/axiom-level-baseline.json`
  --shrink           drop the baseline entries that are gone; never adds one
  --write-baseline   first baseline; refuses when one exists
  --selftest         known positives and negatives
"""
from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAPER = ROOT / "folio" / "quantum-observable-universe"
VERDICTS = ROOT / "docs" / "audits" / "definition-level-verdicts.json"
BASELINE = ROOT / "docs" / "audits" / "axiom-level-baseline.json"
LEVELS = ("braid", "category", "duals", "strands", "aether", "ring", "observability",
          "transcription", "geometry", "input", "classical")
DEBT = ("earlier", "unused", "axioms-not-in-lean", "tau-not-in-lean")

LABEL = re.compile(r"""^\s*label:\s*["']((?:def|ident|thm|prop|lem|cor):[^"']+)["']""", re.M)
LEAN_REF = re.compile(r"""^\s*ref:\s*["']([^"']+)["']""", re.M)
# The page assumes the universe: "Let (C, A, tau) be a quantum observable universe", "In a QOU".
ASSUMES_QOU = re.compile(
    r"\b(?:let|within|consider|in|over|given|for|suppose)\b[^.]{0,90}?"
    r"\b(?:quantum[ -]observable[ -]universe|QOU)\b", re.I)
NAMES_TAU = re.compile(
    r"\b(?:transcription|fib(?:re|er))[ -]functor\b|SU\}?\(?_\{?q\}?\(2\)|\bafter transcription\b", re.I)
NOT_TAU = re.compile(
    r"\b(?:no|without(?: an?| any| the)?|before(?: the| any)?|independent of(?: the| any)?|nor an?)\s+"
    r"(?:transcription|fib(?:re|er))[ -]functor\b", re.I)
LEAN_QOU = re.compile(r"\bC?QuantumObservableUniverse\b")
MARKUP = re.compile(r":(?:ref|def)term\[([^\]]*)\](?:\{[^}]*\})?|\]\([^)]*\)|\\mathrm|\\mathbf|\{\{.*?\}\}|<!--.*?-->", re.S)


def plain(text: str) -> str:
    text = MARKUP.sub(lambda m: m[1] or " ", text)
    return re.sub(r"\s+", " ", text.replace("{SU}", "SU").replace("**", "").replace("[", " "))


def assumes_qou(text: str) -> bool:
    return bool(ASSUMES_QOU.search(plain(text)))


def names_tau(text: str) -> bool:
    return bool(NAMES_TAU.search(NOT_TAU.sub(" ", plain(text))))


def digest(text: str) -> str:
    return hashlib.sha256(text.encode()).hexdigest()[:12]


def sibling(name: str):
    """A script of this folder, loaded as a module (their names carry a hyphen)."""
    spec = importlib.util.spec_from_file_location(name.replace("-", "_"), ROOT / "scripts" / f"{name}.py")
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


def pages() -> dict[str, tuple[Path, str, str | None]]:
    out = {}
    for ts in sorted(PAPER.rglob("*.ts")):
        md = ts.with_suffix(".md")
        if ".lake" in ts.parts or not md.exists():
            continue
        source = ts.read_text(encoding="utf-8")
        if label := LABEL.search(source):
            ref = LEAN_REF.search(source)
            out[label[1]] = (md, md.read_text(encoding="utf-8"), ref and ref[1])
    return out


def lean_findings(blocks) -> dict[str, list[str]]:
    """Pages that assume more than the Lean file they cite."""
    index, stages = sibling("lean-ref-check").build_index(), sibling("pre-transcription-audit")
    found: dict[str, list[str]] = {"axioms-not-in-lean": [], "tau-not-in-lean": []}
    for label, (_, text, ref) in blocks.items():
        files = index.decls.get(ref.partition(":")[2], ()) if ref else ()
        qou, tau = assumes_qou(text), names_tau(text)
        if not files or not (qou or tau):
            continue
        code = "\n".join((ROOT / f).read_text(errors="ignore") for f in files)
        clean = stages.strip_comments(code)
        if qou and not LEAN_QOU.search(clean):
            found["axioms-not-in-lean"].append(label)
        if tau and not LEAN_QOU.search(clean) and stages.classify_code(code)["stage"] <= 2:
            found["tau-not-in-lean"].append(label)
    return found


def verdict_findings(verdicts: dict) -> dict[str, list[str]]:
    return {
        "earlier": sorted(k for k, v in verdicts.items() if v.get("earliest") != v.get("now")),
        "unused": sorted(k for k, v in verdicts.items() if v.get("unused")),
    }


def entry_problems(blocks, verdicts: dict) -> list[str]:
    out = []
    for label, (_, text, _) in blocks.items():
        if not label.startswith(("def:", "ident:")):
            continue
        v = verdicts.get(label)
        if v is None:
            out.append(f"UNREAD   {label}")
        elif v.get("sha") != digest(text):
            out.append(f"EXPIRED  {label}: the page changed after it was read")
    for label, v in verdicts.items():
        bad = v.get("now") not in LEVELS or v.get("earliest") not in LEVELS or not v.get("observability")
        if bad or (v["now"] != v["earliest"] or v.get("unused")) and not v.get("reason"):
            out.append(f"BAD      {label}: needs now, earliest, observability, and a reason for a finding")
        if label not in blocks:
            out.append(f"GONE     {label}: no such block; remove the entry")
    return out


def growth(now: dict, baseline: dict) -> list[str]:
    return [f"NEW      {label}: {cls}" for cls in DEBT
            for label in sorted(set(now[cls]) - set(baseline.get(cls, [])))]


def load(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8")) if path.exists() else {}


def save(path: Path, data: dict) -> None:
    path.write_text(json.dumps(data, indent=1, sort_keys=True, ensure_ascii=False) + "\n", encoding="utf-8")


def selftest() -> int:
    page = {"def:x": (Path("x.md"), "text", None)}
    good = {"now": "ring", "earliest": "ring", "observability": "none", "sha": digest("text")}
    empty = {c: [] for c in DEBT}
    checks = {
        "assumes": assumes_qou(r"Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#q}."),
        "assumes, abbreviated": assumes_qou("In a QOU, let $p$ be a point."),
        "quantum universe is weaker": not assumes_qou("Let $(C, A)$ be a quantum universe."),
        "next sentence": not assumes_qou("Let $n$ be a number. A quantum observable universe has more."),
        "tau": names_tau("the fibre functor $\\tau$") and names_tau(r"$\mathrm{SU}_q(2)$"),
        "tau denied": not names_tau("It uses no fibre functor and is stated before the transcription functor."),
        "tau lepton": not names_tau("The $\\tau$ lepton."),
        "good entry": entry_problems(page, {"def:x": good}) == [],
        "unread": len(entry_problems(page, {})) == 1,
        "expired": len(entry_problems(page, {"def:x": {**good, "sha": "0"}})) == 1,
        "finding without a reason": len(entry_problems(page, {"def:x": {**good, "earliest": "braid"}})) == 1,
        "gone": len(entry_problems({}, {"def:x": good})) == 1,
        "growth": growth({**empty, "unused": ["a", "b"]}, {"unused": ["a"]}) == ["NEW      b: unused"],
        "shrink is allowed": growth(empty, {"unused": ["a"]}) == [],
    }
    failed = [name for name, ok in checks.items() if not ok]
    print(f"selftest: {len(checks) - len(failed)} of {len(checks)} passed" + "".join(f"\nFAIL {n}" for n in failed))
    return 1 if failed else 0


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    mode = parser.add_mutually_exclusive_group()
    for flag in ("summary", "check", "shrink", "write-baseline", "selftest"):
        mode.add_argument(f"--{flag}", action="store_true")
    mode.add_argument("--list", choices=DEBT)
    args = parser.parse_args()
    if args.selftest:
        return selftest()

    blocks, verdicts, baseline = pages(), load(VERDICTS), load(BASELINE)
    now = {**verdict_findings(verdicts), **lean_findings(blocks)}
    now = {cls: sorted(now[cls]) for cls in DEBT}

    if args.list:
        for label in now[args.list]:
            reason = verdicts.get(label, {}).get("reason", "") if args.list in ("earlier", "unused") else ""
            print(f"{label}\t{blocks[label][0].relative_to(ROOT) if label in blocks else '-'}\t{reason}")
        return 0
    if args.write_baseline:
        if BASELINE.exists():
            print("a baseline exists; use --shrink", file=sys.stderr)
            return 1
        save(BASELINE, now)
    elif args.shrink:
        save(BASELINE, {cls: sorted(set(baseline.get(cls, [])) & set(now[cls])) for cls in DEBT})
    elif args.check:
        problems = entry_problems(blocks, verdicts) + growth(now, baseline)
        print("\n".join(problems))
        print(f"axiom-level: {len(verdicts)} definitions read, "
              + ", ".join(f"{len(now[c])} {c}" for c in DEBT) + f", {len(problems)} problem(s)")
        return 1 if problems else 0

    print(f"{len(blocks)} statement blocks, {len(verdicts)} definitions read")
    for field in ("now", "earliest"):
        count = Counter(v[field] for v in verdicts.values())
        print(f"  {field:9}" + ", ".join(f"{lvl} {count[lvl]}" for lvl in LEVELS))
    uses = sum(not v["observability"].startswith("none") for v in verdicts.values())
    print(f"  {uses} definitions use an observability axiom, directly or through rank two or three")
    for cls in DEBT:
        print(f"  {cls:20}{len(now[cls])}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
