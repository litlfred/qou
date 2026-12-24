#!/usr/bin/env python3
"""Hardcoded muon-q0 literals: at least four mutually inconsistent families.

Bean `qou-o922` (the muon-pin register drain), bean `qou-bred` (A-vs-C),
successor to `docs/audits/2026-08-19-codata-edition-straddle-corpus-sweep.md`.

WHAT PROMPTED IT
----------------
Draining the undeclared-muon-pin risk register, 19 of its 40 members turned out
to HARDCODE q0 as a string literal rather than resolve it. That makes the
register's premise wrong for them: it flags producers that would "resolve
PROTON on re-run", and a producer whose q0 is a literal never resolves at all.

Checking those literals against the canonical pin then produced a larger
finding, which is what this audit records.

THE FINDING
-----------
The corpus does not carry one hardcoded muon q0. It carries several, and they
disagree with each other AND with the canonical pin. Grouping every literal of
the form `1.10997859555...` by the character at which it first diverges from
`_q0_value_for_anchor("muon")`:

  * a large family diverging at char 13 -- the `...5541805...` value, i.e. the
    CODATA-stale-edition derivation (`Vol(4_1)/206.7682830`). Several match it
    to 33-51 chars, so these are transcriptions of a value the corpus has since
    superseded;
  * literals diverging at chars 18 and 19 -- A-family, but wrong from the 18th
    digit on. Neither the canonical pin nor the stale one;
  * literals diverging at chars 50 and 52 -- deep-tail divergence, consistent
    with rounding at transcription;
  * clean truncated prefixes of the canonical pin, at lengths from 14 to 70 --
    correct but at wildly varying precision.

Only the last group is defensible, and even there a 14-character transcription
of a 70-character constant is a precision decision nobody recorded.

WHY IT MATTERS, AND WHY IT IS NOT JUST TIDINESS
------------------------------------------------
This is the same lesson the CODATA edition sweep drew -- "read the authority,
do not transcribe it" -- one layer down. That sweep fixed the CONSTANTS
registry to read the NIST table. These sites transcribe the *derived substrate
pin*, so they are immune to that fix: `qou_substrate.constants` can be perfectly
correct and a probe carrying `Q0 = "1.1099785955541810"` still computes at a
superseded value.

A transcribed constant also defeats the anchor machinery entirely. Such a
producer cannot be re-pinned, cannot be flipped by `QOU_Q0_ANCHOR`, and reports
a `q0Anchor` that describes the label rather than the computation.

SCOPE
-----
Scope-(a) MEASUREMENT. It classifies literals; it changes none of them, wires
nothing, and asserts nothing about which value any given producer SHOULD use --
that turns on the A-vs-C question, which is an owner ruling (bean `qou-bred`).
Ratcheted so the count cannot grow silently.

Usage:
    python3 computations/audits/hardcoded_q0_literal_families_audit.py
    python3 ... --strict       # exit 1 if the divergent count grows
    python3 ... --self-test    # prove the ratchet fires; writes nothing

Output:
    computations/audits/hardcoded-q0-literal-families.witness.json
"""

from __future__ import annotations

# This module READS q0 in order to AUDIT it: it compares literals and anchor
# values, and does not compute at the substrate pin. The q0-independence checker
# cannot separate the two statically -- this file imports `_q0_value_for_anchor`,
# a signal as strong as any, for exactly the opposite purpose -- so the role is
# DECLARED here rather than guessed by a pattern in the checker.
Q0_ROLE = "auditor"

import argparse
import json
import re
import sys
import time
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import _path_bridge  # noqa: E402, F401

sys.path.insert(0, str(HERE.parents[1] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder, _q0_value_for_anchor  # noqa: E402

_T0 = time.monotonic()

#: Ratchet on literals that DIVERGE from the canonical pin (not mere
#: truncations). Drains as sites are migrated to read the pin; must never grow.
#:
#: 72 -> 61 (PR #5535), in two steps.
#:
#: 72 -> 69: the char-52 family is gone -- `q0_anchor_gate_test` and
#: `mu3_anchor_consistency_probe` both transcribed the anchor and both got its
#: tail wrong from digit 52 -- and `probe_qbeta_form` took char-18 from 2 to 1.
#: All three now READ `_q0_value_for_anchor("muon")`.
#:
#: 69 -> 61: eight PRINT-ONLY sites. A file that emits no witness costs nothing
#: to migrate, so "defer until #5500" never applied to it; that was established
#: by scanning for `WitnessBuilder` / `json.dump` / `.save(`, not assumed from
#: the family label. All eight re-run at exit 0 with their assertions intact.
#:
#: The remaining 61 are classified in `q0-literal-classification.json`: only
#: **37** are class-(a) defects, and each says WHY it is deferred --
#: 32 cost (emits a witness, so reading the anchor regenerates it twice, B->A
#: now and A->C at #5500) and 5 correctness (a frozen tr_M or a B-built
#: y_lambda beside it, so moving q0 alone CREATES a straddle). 24 are class
#: (b) / (c) / (d): do NOT count this number as a defect backlog, and do NOT
#: migrate a class-(b) site -- the code names a superseded value in order to
#: detect it, so re-pinning one disables the check it powers.
#:
#: 61 -> 107 (2026-12-21, bean qou-2whe follow-on): NOT growth. The muon anchor
#: moved A -> C (owner ruling 2026-08-22), so every A literal that was a clean
#: prefix became divergent at once. All 107 live sites are now classified in the
#: ledger (5 a, 45 b, 37 c, 20 d); 34 rows whose sites had drained moved to its
#: `drained_2026_12_21` section. Re-baselined deliberately, with the ledger.
BASELINE_DIVERGENT = 107

# 🛑 TWO MEASURED BLIND SPOTS — this audit's divergent list is NOT the population
# (added 2026-08-30, bean `qou-tekx`). Both live in `_LITERAL` below, and both
# were found by starting from a witness rather than from this audit.
#
# Read this with the count in front of you, not instead of it: a fresh run on
# `main` reports ~219 divergent A-literals and BOTH assertions failing
# (`1_divergent_set_has_not_grown` and `2_more_than_one_family_exists`, the
# latter having moved 1 -> 0 as `canon` became C). So the audit is loud, not
# quiet. The defect is that its loudness is about one spelling of the problem
# while two others pass through it silently:
#
#   _LITERAL = re.compile(r'["\'](1\.10997859555[0-9]{1,})["\']')
#                          ^^^^^^                    ^^^^^^^^^^^^^
#                          quotes REQUIRED           prefix PINNED to the A/B family
#
# 1. BARE FLOAT LITERALS ARE INVISIBLE. The pattern only matches a value inside
#    quotes, i.e. a STRING transcription. A bare `Q0 = 1.1099785955573347` is a
#    float64 literal and never matches. Measured over non-deprecated
#    `computations/**/*.py`: 201 files carry a quoted A/B literal (visible), 130
#    carry a bare one, and **104 carry ONLY a bare one** — invisible to this
#    audit in its entirety. Worked case: `probes/he_nu_sdp_{barfold_h9_test,
#    psd_count_test,saturation_obstruction}.py` each set `Q0 = 1.1099785955573347`
#    at module level (the RETIRED A pin, as a float), write it to the witness as
#    `"q0"`, then call the stamper with `q0_anchor=None` — which resolves to
#    proton and writes `q0Value` = the proton pin. The witness therefore declares
#    an anchor it did not compute at, and this audit lists none of the three.
#
# 2. THE CANONICAL PIN'S OWN LITERALS ARE INVISIBLE. The prefix `1.10997859555`
#    is the A/B family. Since `fca08de7d29` (2026-08-28) the canonical muon value
#    is C, `1.10997859564273...`, which this pattern cannot match in ANY form.
#    28 non-deprecated files carry a C literal and none is examined — verified
#    against a FRESH witness, not the committed one. So the migration moved the
#    target and left the detector aimed at where it used to be, while making
#    every A-literal divergent at once, which is what the ~219 is.
#
# STATUS 2026-12-21 (bean `qou-2whe`): all three blind spots -- quotes, the A/B
# prefix, and the computations/-only scope (see the bean) -- are now covered by
# the WIDE pass (`scan_wide()`, witness `result.wide_scan`, assertion 3). The
# legacy pattern below is kept unchanged ON PURPOSE: the classification ledger
# keys on it. The wide pass carries its own provisional triage instead.
#
# NOT every hit is a defect, and widening the pattern without triage would be
# worse than the blind spot: an audit that DELIBERATELY names a superseded value
# in order to detect it (class (b) in `q0-literal-classification.json`) must
# carry the literal, and so must a witness recording history. The certain finding
# here is about the DETECTOR; the per-file verdict is not settled.


def ratchet_fires(count: int, baseline: int) -> bool:
    """The ratchet's ONE predicate. ``main()`` and ``_self_test()`` must both
    call this -- that shared call is the whole point.

    Previously each spelled the comparison out separately, and the self-test
    spelled it against literals: ``fires = n > (n - 1)``, ``holds = not (n > n)``.
    Both are tautologies for every ``int``, so ``--self-test`` returned 0
    unconditionally and could not report failure. It printed the numbers while
    never touching the predicate it claimed to test; flipping ``>`` to ``>=``
    in ``main()`` would not have moved it.

    Routed through here, a flipped operator is caught: ``>=`` breaks the
    ``holds`` leg (``not (n >= n)`` is False) and ``<`` breaks the ``fires``
    leg. The test can now fail, which is the only property that made it worth
    having.
    """
    return count > baseline

#: Only literals long enough to be a deliberate transcription rather than a
#: display rounding. 14 chars still discriminates muon from proton.
_MIN_LEN = 14
_LITERAL = re.compile(r'["\'](1\.10997859555[0-9]{1,})["\']')

_SCAN_ROOT = HERE.parent


def _acceptable(lit: str, canon: str) -> bool:
    """Is `lit` the canonical pin, truncated or correctly rounded to its length?

    Truncation and round-half-up at the literal's own precision are both
    faithful transcriptions. Only a value that is neither is a finding.
    Implemented on the digit string with `decimal`, so no float64 anywhere.
    """
    if canon.startswith(lit):
        return True
    from decimal import Decimal, ROUND_HALF_UP, localcontext
    n_sig = len(lit.replace(".", "").lstrip("0"))
    if n_sig < 1 or n_sig > len(canon):
        return False
    try:
        with localcontext() as ctx:
            ctx.prec = len(canon) + 10
            rounded = Decimal(canon).quantize(
                Decimal(1).scaleb(-(len(lit) - lit.index(".") - 1)),
                rounding=ROUND_HALF_UP)
    except Exception:  # noqa: BLE001
        return False
    return str(rounded) == lit


def scan() -> dict:
    canon = _q0_value_for_anchor("muon") or ""
    if not canon:
        raise RuntimeError("cannot load the canonical muon pin to compare against")

    families: dict[int | None, list] = defaultdict(list)
    for p in sorted(_SCAN_ROOT.rglob("*.py")):
        rel = p.relative_to(_SCAN_ROOT)
        if "worktrees" in rel.parts or ("_deprecated" in rel.parts or "fsh-guts" in rel.parts):
            continue
        try:
            src = p.read_text(encoding="utf-8", errors="replace")
        except Exception:  # noqa: BLE001
            continue
        # `sorted(set(...))`, not `set(...)`. Iterating a set OF STRINGS is
        # order-nondeterministic across processes (PYTHONHASHSEED randomisation),
        # so this producer emitted a DIFFERENT witness on every run: three
        # back-to-back runs in one container came out identical as a set (72
        # entries each) and different as a list every time. Confirmed directly —
        # the same `set(...)` under PYTHONHASHSEED=1 and =2 yields different
        # orders.
        #
        # That is not cosmetic for a witness: byte-identical reproducibility is
        # impossible, every diff shows churn that means nothing, and a
        # `scriptHash` staleness can never be cleared by re-running, because the
        # re-run never reproduces. The rest of this file already sorts
        # (`sorted(_SCAN_ROOT.rglob(...))`, `sorted(divergent)`); this was the one
        # unsorted iteration. Found while refreshing this witness for bean
        # `qou-1brv`; I first mis-attributed the churn to the mpmath version,
        # which two runs under a FIXED mpmath disproved.
        for lit in sorted(set(_LITERAL.findall(src))):
            if len(lit) < _MIN_LEN:
                continue
            # A literal is ACCEPTABLE if it is the canonical pin either
            # truncated or correctly ROUNDED to its own length. Rounding is
            # not an error and must not be reported as one: 75 sites carry
            # `…878015…` rendered at 51 figures as `…87802`, which is right.
            # Classifying that as divergence would have reported the corpus's
            # single largest correctly-transcribed family as defective.
            at = None if _acceptable(lit, canon) else next(
                (k for k in range(min(len(lit), len(canon)))
                 if lit[k] != canon[k]), None)
            if at is None and not _acceptable(lit, canon):
                at = min(len(lit), len(canon))  # differs only by being longer
            families[at].append({"file": str(p.relative_to(HERE.parents[1])),
                                 "literal": lit, "length": len(lit)})
    return {"canonical": canon, "families": families}


# ---------------------------------------------------------------------------
# WIDE SCAN (bean `qou-2whe`, 2026-12-21): the three blind spots, closed in a
# SEPARATE population so the ledger-backed one above is left untouched.
#
# `scan()` stays exactly as it was: `q0_literal_classification_audit.py`
# reuses it and keys its ledger on (file, literal), so widening it in place
# would turn every new hit into an "unclassified" row at once. The bean's
# condition was "widen only with the triage classes extended alongside", so
# the wide scan carries its own provisional triage and its own ratchet:
#
#   blind spot 1 (quotes required)   -> quoted AND bare literals, tagged `form`
#   blind spot 2 (A/B prefix pinned) -> every muon-shaped literal 1.10997859…,
#                                       tagged `family` A/B (retired) or C
#   blind spot 3 (computations/ only)-> every root in `_WIDE_ROOTS`
#
# Each hit is tagged `location` = code | prose (comment or docstring, via the
# sibling `q0_hardcoded_pin_audit.strip_comments_and_docstrings`, so the two
# audits agree on what counts as prose) and `status` = faithful | divergent
# against the canonical pin. `triage` is the ledger class when the
# classification ledger already has the (file, literal) row, and otherwise a
# PROVISIONAL class marked with `?`:
#
#   c?  prose only                  (documentation; not a defect)
#   b?  file declares Q0_ROLE = "auditor" or a `reference-literal-intentional`
#       marker, or is an audit (an `audits/` directory, or `_audit` / `census`
#       in its name)                (names a value in order to detect it)
#   d?  under a `tests/` directory  (pinned expectation)
#   g   generated mirror (`qou-mass/src/qou_mass/_internal`; never hand-edit)
#   a?  everything else in code     (candidate defect: confirm per file)
#
# A `?` class is a READ QUEUE, not a verdict, for the same reason the ledger
# exists. The ratchet counts only divergent `a?` hits in code: that is the
# population a new careless transcription lands in.
# ---------------------------------------------------------------------------

#: Roots scanned by the wide pass (repo-relative). `docs/audits/scripts` is the
#: one the bean singles out: it emits committed witnesses and was unscanned.
_WIDE_ROOTS = ("computations", "docs/audits/scripts", "tools", "tests",
               "probes", "qou-mass", "scripts")
_WIDE_SKIP_PARTS = {"_deprecated", "fsh-guts", "worktrees", "node_modules",
                    ".lake", "__pycache__"}
#: Muon-shaped: 1.10997859 then at least 4 more digits (14 chars, the same
#: floor as `_MIN_LEN`). The proton pin is 1.10997858…, so it never matches.
_WIDE_LITERAL = re.compile(r"(?<![0-9.])1\.10997859[0-9]{4,}")
_GENERATED_PREFIX = "qou-mass/src/qou_mass/_internal/"
_LEDGER = HERE / "q0-literal-classification.json"
#: Rows for sites only the wide pass sees (class e = not a q0 at all).
_WIDE_LEDGER = HERE / "q0-literal-classification-wide.json"

#: Ratchet for the wide pass: divergent `a?` literals in CODE. Recorded from
#: the first run (2026-12-21, main 0017a91afe), deliberately, not as a side
#: effect of widening; drains as sites are migrated or triaged into the ledger.
#: 31 -> 0 (2026-12-21): every one triaged into the main ledger or
#: `q0-literal-classification-wide.json`. Any new untriaged site now fails.
BASELINE_WIDE_UNTRIAGED = 0


def _family(lit: str) -> str:
    if lit.startswith("1.10997859555"):
        return "A/B (retired)"
    if lit.startswith("1.10997859564"):
        return "C (canonical)"
    return "other"


def _ledger_classes() -> dict:
    """(file, literal) -> class, from the main ledger and the wide-only one."""
    out: dict = {}
    for path in (_LEDGER, _WIDE_LEDGER):
        try:
            rows = json.loads(path.read_text(encoding="utf-8"))["entries"]
        except Exception:  # noqa: BLE001
            continue
        out.update({(r["file"], r["literal"]): r["class"] for r in rows})
    return out


def scan_wide() -> dict:
    """Every muon-shaped q0 literal, quoted or bare, in every `_WIDE_ROOTS`."""
    from q0_hardcoded_pin_audit import strip_comments_and_docstrings  # noqa: PLC0415
    canon = _q0_value_for_anchor("muon") or ""
    if not canon:
        raise RuntimeError("cannot load the canonical muon pin to compare against")
    repo = HERE.parents[1]
    ledger = _ledger_classes()
    hits = []
    for root in _WIDE_ROOTS:
        base = repo / root
        if not base.is_dir():
            continue
        for p in sorted(base.rglob("*.py")):
            rel = p.relative_to(repo)
            if _WIDE_SKIP_PARTS & set(rel.parts):
                continue
            try:
                src = p.read_text(encoding="utf-8", errors="replace")
            except Exception:  # noqa: BLE001
                continue
            if not _WIDE_LITERAL.search(src):
                continue
            code = strip_comments_and_docstrings(src)
            code_lits = set(_WIDE_LITERAL.findall(code))
            role_b = ('Q0_ROLE = "auditor"' in src
                      or "reference-literal-intentional" in src
                      or "audits" in rel.parts
                      or any(w in p.stem for w in ("_audit", "census")))
            seen = set()
            for m in _WIDE_LITERAL.finditer(src):
                lit = m.group(0)
                prev = src[m.start() - 1] if m.start() else ""
                form = "quoted" if prev in "\"'" else "bare"
                key = (lit, form)
                if key in seen:
                    continue
                seen.add(key)
                srel = str(rel)
                location = "code" if lit in code_lits else "prose"
                status = "faithful" if _acceptable(lit, canon) else "divergent"
                if (srel, lit) in ledger:
                    triage = ledger[(srel, lit)]
                elif srel.startswith(_GENERATED_PREFIX):
                    triage = "g"
                elif location == "prose":
                    triage = "c?"
                elif role_b:
                    triage = "b?"
                elif "tests" in rel.parts:
                    triage = "d?"
                else:
                    triage = "a?"
                hits.append({"file": srel, "literal": lit, "form": form,
                             "family": _family(lit), "location": location,
                             "status": status, "triage": triage})
    return {"canonical": canon, "hits": hits}


def _wide_summary(hits: list) -> dict:
    def count(key):
        out: dict = defaultdict(int)
        for h in hits:
            out[h[key]] += 1
        return dict(sorted(out.items()))
    untriaged = [h for h in hits if h["triage"] == "a?"
                 and h["location"] == "code" and h["status"] == "divergent"]
    legacy_visible = [h for h in hits if h["form"] == "quoted"
                      and h["literal"].startswith("1.10997859555")
                      and h["file"].startswith("computations/")]
    return {
        "roots": list(_WIDE_ROOTS),
        "hit_count": len(hits),
        "files": len({h["file"] for h in hits}),
        "by_form": count("form"),
        "by_family": count("family"),
        "by_location": count("location"),
        "by_status": count("status"),
        "by_triage": count("triage"),
        "by_root": dict(sorted(
            ((r, sum(1 for h in hits if h["file"].startswith(r + "/")))
             for r in _WIDE_ROOTS), key=lambda kv: kv[0])),
        "visible_to_legacy_pattern": len(legacy_visible),
        "untriaged_code_divergent": len(untriaged),
        "baseline_untriaged": BASELINE_WIDE_UNTRIAGED,
    }


def _self_test() -> int:
    """Prove the ratchet fires WITHOUT writing a witness.

    Deliberately does not call main(): main() saves, and a self-test whose
    side effect is writing its own forced-failure output into the committed
    artifact is the defect this pattern exists to avoid (see the sibling
    undeclared_muon_pin_flip_risk_audit, where exactly that happened).
    """
    fams = scan()["families"]
    n = sum(len(v) for k, v in fams.items() if k is not None)
    fires = ratchet_fires(n, n - 1)   # the REAL predicate, at baseline n-1
    holds = not ratchet_fires(n, n)   # and at baseline n
    print(f"self-test: {n} divergent literals")
    print(f"  ratchet FIRES at baseline {n - 1}: {fires}  (expect True)")
    print(f"  ratchet HOLDS at baseline {n}:     {holds}  (expect True)")
    w = _wide_summary(scan_wide()["hits"])["untriaged_code_divergent"]
    w_fires = ratchet_fires(w, w - 1)
    w_holds = not ratchet_fires(w, w)
    print(f"  wide pass: {w} untriaged divergent; fires at {w - 1}: {w_fires}, "
          f"holds at {w}: {w_holds}  (expect True, True)")
    fires, holds = fires and w_fires, holds and w_holds
    agree = "" if BASELINE_DIVERGENT == n else f"  <-- DISAGREES with live {n}"
    print(f"  BASELINE_DIVERGENT in source: {BASELINE_DIVERGENT}{agree}")
    print("  no witness written")
    return 0 if (fires and holds) else 1


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--strict", action="store_true",
                    help="exit 1 if the divergent-literal count exceeds the baseline")
    ap.add_argument("--self-test", action="store_true",
                    help="prove the ratchet fires; writes nothing")
    args = ap.parse_args(argv)
    if args.self_test:
        return _self_test()

    r = scan()
    canon, fams = r["canonical"], r["families"]
    clean = fams.get(None, [])
    divergent = {k: v for k, v in fams.items() if k is not None}
    n_div = sum(len(v) for v in divergent.values())

    print("=" * 76)
    print("Hardcoded muon-q0 literals, grouped by first divergence from the pin")
    print("=" * 76)
    print(f"  canonical pin ({len(canon)} chars): {canon[:52]}…\n")
    print(f"  clean prefixes (correct, truncated) : {len(clean)}")
    if clean:
        lens = sorted(x["length"] for x in clean)
        print(f"      lengths {lens[0]}..{lens[-1]}  <- precision varies "
              f"{lens[-1] - lens[0]} chars across sites")
    print(f"  DIVERGENT literals                  : {n_div}"
          f"   (baseline {BASELINE_DIVERGENT})")
    for at in sorted(divergent):
        grp = divergent[at]
        print(f"\n    diverges at char {at}  ({len(grp)} site(s))")
        print(f"      canonical: …{canon[at:at + 12]}")
        for e in grp[:6]:
            print(f"      lit …{e['literal'][at:at + 12]}  [{e['length']}]  {e['file']}")
        if len(grp) > 6:
            print(f"      … and {len(grp) - 6} more")

    wide_hits = scan_wide()["hits"]
    wide = _wide_summary(wide_hits)
    wide_grew = ratchet_fires(wide["untriaged_code_divergent"],
                              BASELINE_WIDE_UNTRIAGED)
    print(f"\n  WIDE pass (quoted + bare, A/B + C, {len(_WIDE_ROOTS)} roots): "
          f"{wide['hit_count']} literals in {wide['files']} files; "
          f"{wide['visible_to_legacy_pattern']} visible to the legacy pattern")
    print(f"    by triage: {wide['by_triage']}")
    print(f"    untriaged divergent in code (a?): "
          f"{wide['untriaged_code_divergent']}  (baseline {BASELINE_WIDE_UNTRIAGED})")

    grew = ratchet_fires(n_div, BASELINE_DIVERGENT)
    assertions = [
        {"name": "1_divergent_set_has_not_grown", "passed": not grew,
         "detail": f"{n_div} divergent literals vs baseline {BASELINE_DIVERGENT}. "
                   "Growth means a new site transcribed a q0 that disagrees with "
                   "the canonical pin."},
        {"name": "2_more_than_one_family_exists", "passed": len(divergent) > 1,
         "detail": f"{len(divergent)} distinct divergence points "
                   f"({sorted(divergent)}). More than one means the corpus "
                   "carries mutually inconsistent hardcoded pins, not a single "
                   "stale value -- which is the finding."},
        {"name": "3_wide_untriaged_set_has_not_grown", "passed": not wide_grew,
         "detail": f"{wide['untriaged_code_divergent']} divergent muon-shaped "
                   f"literals in CODE with provisional class a? (wide pass: "
                   f"quoted and bare, A/B and C families, roots "
                   f"{', '.join(_WIDE_ROOTS)}) vs baseline "
                   f"{BASELINE_WIDE_UNTRIAGED}. Growth means a new site "
                   "transcribed a muon q0 that no ledger row or triage rule "
                   "explains (bean qou-2whe)."},
    ]
    all_passed = all(a["passed"] for a in assertions)

    payload = {
        "computation_method": (
            "Regex-scans computations/**/*.py (excluding _deprecated and agent "
            "worktrees) for string literals matching 1.10997859555…, and groups "
            "them by the first character index at which they disagree with "
            "_q0_value_for_anchor('muon'). Pure string comparison; no float64, "
            "no arithmetic."),
        "description": (
            "The corpus carries several mutually inconsistent HARDCODED muon-q0 "
            "literals, not one. Grouped by first divergence from the canonical "
            "pin they fall into distinct families -- including a large one that "
            "transcribes the CODATA-stale-edition derivation, and others wrong "
            "from the 18th-19th digit. Clean truncated prefixes also vary in "
            "precision from 14 to 70 characters. Found while draining the "
            "undeclared-muon-pin register, where 19 of 40 members turned out to "
            "hardcode q0 and so were never at risk of the flip the register "
            "detects."),
        "audit_only": True,
        "tier": "empirical",
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Reads no substrate value as an input. It loads the canonical muon "
            "pin as a reference STRING and compares other strings against it "
            "character-wise, computing nothing from any of them."),
        "scope": (
            "scope-(a) MEASUREMENT. Classifies literals; changes none, wires "
            "nothing, and asserts nothing about which value a given producer "
            "SHOULD use -- that turns on A-vs-C, an owner ruling (bean "
            "qou-bred)."),
        "assertions": assertions,
        "allPassed": all_passed,
        "result": {
            "canonical_pin": canon,
            "clean_prefix_count": len(clean),
            "clean_prefix_lengths": sorted(x["length"] for x in clean),
            "divergent_count": n_div,
            "baseline_divergent": BASELINE_DIVERGENT,
            "families": {str(k): v for k, v in sorted(divergent.items())},
            # Prose-only (`c?`) hits are counted in the summary but not
            # listed: they are documentation, and listing ~300 of them would
            # bury the code hits a reader needs.
            "wide_scan": {**wide, "hits": [h for h in wide_hits
                                           if h["triage"] != "c?"]},
            "caveat_not_split_source_vs_doc": (
                "This count is SITES, not defects. It has NOT been split into "
                "code that computes with the literal versus documentation, "
                "docstrings, test fixtures and audits that quote it on purpose "
                "-- this audit's own file and muon_pin_three_values_probe are "
                "both in the char-13 group precisely because they DOCUMENT the "
                "stale value. The predecessor CODATA sweep made exactly this "
                "mistake and had to correct itself: its 'code that computes a "
                "wrong number' bullet was 'wrong for 87 % of its own count'. "
                "Do not quote 65 as a defect count. The split is the next step."),
            "verdict": (
                "Transcribed pins defeat the anchor machinery: such a producer "
                "cannot be re-pinned, cannot be flipped by QOU_Q0_ANCHOR, and "
                "reports a q0Anchor describing its label rather than its "
                "computation. This is the CODATA sweep's 'read the authority, "
                "do not transcribe it' one layer down -- that sweep fixed the "
                "CONSTANTS registry, and these sites transcribe the DERIVED "
                "substrate pin, so they are immune to it."),
        },
        "context": {
            "beans": ["qou-o922", "qou-bred"],
            "predecessor": "docs/audits/2026-08-19-codata-edition-straddle-corpus-sweep.md",
            "register_premise_defect": (
                "19 of the 40 undeclared-muon-pin register members hardcode q0, "
                "so the register's premise -- 'would resolve PROTON on re-run' "
                "-- does not hold for them. They are not at risk of that flip."),
        },
    }
    b = WitnessBuilder.wrap_legacy(
        "hardcoded-q0-literal-families", payload, script_path=__file__,
        engine="python", output_dir=HERE, start_time=_T0)
    out = b.save()
    print(f"\nwitness -> {out}")
    if args.strict and grew:
        print(f"STRICT: divergent set grew {BASELINE_DIVERGENT} -> {n_div}",
              file=sys.stderr)
        return 1
    if args.strict and wide_grew:
        print(f"STRICT: wide untriaged set grew {BASELINE_WIDE_UNTRIAGED} -> "
              f"{wide['untriaged_code_divergent']}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
