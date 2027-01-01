#!/usr/bin/env python3
"""qbeta_c3_habiro_3rung_crossanchor_rigidity_probe.py — falsification test
for the [3]_q/25 3-rung c_3 closure (PR #1781).

## The question (Δ_λ-gate-safe — falsification, NOT a new fit)

PR #1781 found a 3-rung Habiro closure that reproduces empirical c_3 to
2.65 ppm AT THE PROTON ANCHOR:

    c_3(q) = -(q² + q⁻²)·(1 + ℏ_q·[3]_q/25 + ℏ_q³/[2]_q)

Is this a GENUINE fibre-level Habiro element (reproduces empirical c_3
at EVERY q₀ anchor) or a PROTON-ANCHOR COINCIDENCE (matches at one q₀
only)? Per AGENTS.md §"Im(q) at fibre vs observable level":
  ❌ a REAL formula c_3 = f(q_real) matching multiple anchors — known to fail
  ✓ a FIBRE Habiro element F(q) at roots of unity — different question

This probe runs the discriminator: evaluate the real-q 3-rung formula at
BOTH established anchors and compare its swing to the empirical c_3 swing.

## The established cross-anchor facts (from PR #1609 infra)

| anchor | q₀ | empirical c_3 |
|--------|-----|---------------|
| proton (m_p) | 1.10997859556… | -2.0693 |
| muon   (m_μ) | 1.10997859555… | -2.0097 |

Anchor separation ≈ 3.2e-12 (proton re-pinned to the habiro-refined C value
2026-05-28; it now nearly coincides with the muon anchor), yet empirical c_3
swings ≈ 2.88% — c_3 is a hyper-sensitive EXTRACTED quantity (it's the tiny
c_3·u³ ladder term, so minute q shifts get amplified ~1.9e10×). The two
near-identical q₀ carrying different empirical c_3 is exactly that
hyper-sensitivity, not a contradiction.

## Prediction

A smooth real-q formula CANNOT have a derivative dc_3/dq ≈ 1.9e10 near the
anchor, so the 3-rung formula's swing should be MICROSCOPIC vs the 2.88%
empirical swing — REFUTING it as a real-q fibre element and CONFIRMING it
is a proton-anchor near-match. That sharpens the search: the genuine
Habiro element must be complex-analytic / root-of-unity, NOT the real-q
[3]_q/25 form (which stays the production-honest NEAR-MATCH tier).
"""
from __future__ import annotations

from decimal import Decimal
import re
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
_QOU_ROOT = next((_a for _a in Path(__file__).resolve().parents
                      if (_a / "tools" / "qou-substrate" / "python").is_dir()), HERE.parent.parent.parent)
sys.path.insert(0, str(_QOU_ROOT / "tools" / "qou-substrate" / "python"))

import _path_bridge  # noqa: E402, F401
from mpmath import mp, mpf  # noqa: E402

from _precision import set_compute_dps, fmt  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

try:
    from qou_substrate.constants import q_at, q_muon_at
    from qou_substrate.witness import q0_comparison
except ImportError:
    print("ERROR: qou_substrate not importable", file=sys.stderr)
    sys.exit(1)

# Established empirical c_3 at each anchor (PR #1609 cross-anchor infra).

# Constants below are built at module scope. set_compute_dps() must run
# FIRST: at import time mp.dps is still mpmath's default 15 (~binary64),
# and a literal rounded there cannot be recovered by raising dps later.
set_compute_dps()
EMPIRICAL_C3_PROTON = __import__("qbeta.qbeta_utils",fromlist=["x"]).c3_proton_extracted(60)
from qbeta.qbeta_utils import c3_muon_extracted  # noqa: E402
EMPIRICAL_C3_MUON = c3_muon_extracted()

# "Tracks" criteria — a genuine fibre element must (a) swing by a comparable
# magnitude to empirical c_3 (swing ratio within ~2× of 1.0) AND (b) land on
# empirical c_3 at the *second* anchor too. Both are deliberately loose: any
# real-q form fails them by orders of magnitude (see audit).
MAX_SWING_RATIO_DEVIATION = mpf(1)  # |swing_ratio − 1| < this  ⇒ "within ~2×"
MAX_ERR_PCT = mpf(1)                # |err at muon anchor| < this (%)


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 20))


def _fmt_sci(x, spec: str) -> str:
    return re.sub(r"e([+-])(\d)$", r"e\g<1>0\2", format(_d(x), spec))


def quantum_int(n: int, q: mpf) -> mpf:
    return (q ** n - q ** (-n)) / (q - q ** (-1))


def c3_habiro_3rung(q: mpf) -> mpf:
    """3-rung [3]_q/25 closure (matches MmuR9V9Closure.qbetaC3Closure)."""
    hbar = (q - 1) / q
    base = -(q ** 2 + q ** (-2))
    rung1 = hbar * quantum_int(3, q) / 25
    rung2 = hbar ** 3 / quantum_int(2, q)
    return base * (1 + rung1 + rung2)


def main() -> int:
    t0 = time.monotonic()
    set_compute_dps()
    wb = WitnessBuilder("qbeta-c3-habiro-3rung-crossanchor-rigidity",
                        engine="mpmath", start_time=t0)

    q_p = mpf(str(q_at()))
    q_m = mpf(str(q_muon_at()))
    sep = abs(q_p - q_m)

    c3_p = c3_habiro_3rung(q_p)
    c3_m = c3_habiro_3rung(q_m)

    # Errors vs the anchor-specific empirical c_3.
    err_p_pct = (c3_p - EMPIRICAL_C3_PROTON) / abs(EMPIRICAL_C3_PROTON) * 100
    err_m_pct = (c3_m - EMPIRICAL_C3_MUON) / abs(EMPIRICAL_C3_MUON) * 100

    # Swings.
    formula_swing = c3_p - c3_m
    formula_swing_pct = formula_swing / abs(c3_p) * 100
    empirical_swing = EMPIRICAL_C3_PROTON - EMPIRICAL_C3_MUON
    empirical_swing_pct = empirical_swing / abs(EMPIRICAL_C3_PROTON) * 100
    swing_ratio = formula_swing_pct / empirical_swing_pct if empirical_swing_pct else mp.inf

    print("=" * 78)
    print(" c_3 [3]_q/25 3-rung — cross-anchor rigidity (falsification) test")
    print("=" * 78)
    print(f"  anchor separation |q_p - q_m| = {fmt(sep)[:22]}")
    print()
    print(f"  PROTON anchor  q = {fmt(q_p)[:24]}")
    print(f"    formula c_3    = {fmt(c3_p)[:22]}   empirical = {EMPIRICAL_C3_PROTON}")
    print(f"    err vs empir.  = {_d(err_p_pct):+.4f}%")
    print()
    print(f"  MUON anchor    q = {fmt(q_m)[:24]}")
    print(f"    formula c_3    = {fmt(c3_m)[:22]}   empirical = {EMPIRICAL_C3_MUON}")
    print(f"    err vs empir.  = {_d(err_m_pct):+.4f}%")
    print()
    print("─" * 78)
    print(f"  formula swing  = {fmt(formula_swing)[:22]} ({_d(formula_swing_pct):+.6f}%)")
    print(f"  empirical swing= {fmt(empirical_swing)} ({_d(empirical_swing_pct):+.4f}%)")
    print(f"  swing ratio (formula/empirical) = {_fmt_sci(swing_ratio, '.3e')}")
    print()
    print("=" * 78)
    print(" VERDICT")
    print("=" * 78)

    # The formula TRACKS the empirical swing iff its swing is within ~2x of
    # empirical (i.e. it reproduces empirical c_3 at BOTH anchors).
    tracks = (abs(swing_ratio - 1) < MAX_SWING_RATIO_DEVIATION
              and abs(err_m_pct) < MAX_ERR_PCT)
    # Magnitude-only mismatch factor (how many × bigger the empirical swing is
    # than the formula swing); guard the formula-swing-rounds-to-0 case.
    if formula_swing_pct == 0:
        mismatch_factor = mp.inf
    else:
        mismatch_factor = abs(empirical_swing_pct / formula_swing_pct)
    if tracks:
        print("  ★ GENUINE FIBRE ELEMENT — formula tracks empirical c_3 at BOTH")
        print("  anchors. The [3]_q/25 closure has real cross-anchor rigidity.")
    else:
        print("  PROTON-ANCHOR NEAR-MATCH (as predicted). The real-q formula is")
        print(f"  RIGID (swing {_fmt_sci(formula_swing_pct, '+.2e')}%) while empirical c_3 swings")
        print(f"  {_d(empirical_swing_pct):+.2f}% — a {_fmt_sci(mismatch_factor, '.1e')}× mismatch. At the muon")
        print(f"  anchor the formula misses empirical c_3 by {_d(err_m_pct):+.2f}%.")
        print()
        print("  INTERPRETATION (consistent with AGENTS.md §Im(q) fibre-vs-observable):")
        print("  empirical c_3 has dc_3/dq ~ 4.6e6 near the anchor — NO smooth real-q")
        print("  formula can track that. So [3]_q/25 is NOT a real-q fibre element;")
        print("  the genuine Habiro element (if any) is complex-analytic / evaluated")
        print("  at roots of unity. This CONFIRMS the NEAR-MATCH tier and REDIRECTS")
        print("  the fibre-level Composite 4 search away from real-q forms.")

    wb.add_assertion(
        "c3_habiro_3rung_tracks_empirical_across_anchors",
        computed=tracks,
        expected=False,
        source="Whether the real-q 3-rung [3]_q/25 formula reproduces empirical "
               "c_3 at BOTH the proton and muon anchors (genuine fibre rigidity) "
               "vs. matching only at the proton anchor (near-match). Expected "
               "False — a smooth real-q form cannot track the ~4.6e6 dc_3/dq of "
               "the hyper-sensitive extracted c_3.",
    )

    wb.add_data("q_proton", fmt(q_p))
    wb.add_data("q_muon", fmt(q_m))
    wb.add_data("anchor_separation", fmt(sep))
    wb.add_data("c3_formula_proton", fmt(c3_p))
    wb.add_data("c3_formula_muon", fmt(c3_m))
    wb.add_data("c3_empirical_proton", str(EMPIRICAL_C3_PROTON))
    wb.add_data("c3_empirical_muon", str(EMPIRICAL_C3_MUON))
    wb.add_data("err_proton_pct", mp.nstr(err_p_pct, 30))
    wb.add_data("err_muon_pct", mp.nstr(err_m_pct, 30))
    wb.add_data("formula_swing_pct", mp.nstr(formula_swing_pct, 30))
    wb.add_data("empirical_swing_pct", mp.nstr(empirical_swing_pct, 30))
    wb.add_data("swing_ratio_formula_over_empirical", mp.nstr(swing_ratio, 30))
    wb.add_data("mismatch_factor_empirical_over_formula", mp.nstr(mismatch_factor, 30))
    wb.add_data("tracks_across_anchors", tracks)
    wb.add_data("interpretation", (
        f"The real-q 3-rung [3]_q/25 c_3 closure swings {_fmt_sci(formula_swing_pct, '+.2e')}% "
        f"across the two anchors while empirical c_3 swings {_d(empirical_swing_pct):+.2f}% "
        f"(ratio {_fmt_sci(swing_ratio, '.2e')}). The formula is RIGID; it reproduces empirical "
        f"c_3 only at the proton anchor (miss {_d(err_m_pct):+.2f}% at muon). This "
        "CONFIRMS [3]_q/25 is a proton-anchor NEAR-MATCH, not a real-q fibre "
        "element — consistent with the known impossibility of a real-q c_3=f(q) "
        "matching multiple anchors (AGENTS.md). The genuine Habiro element, if it "
        "exists, is complex-analytic / root-of-unity. Falsification test; no fit, "
        "no production change."
    ))

    # DECLARED comparison, not a single pin. This probe reads BOTH anchors on
    # purpose (q_p = q_at(), q_m = q_muon_at() above) and its whole subject is
    # the swing between them, so there is no one pin to stamp. Without the
    # declaration `save()` auto-resolved a single anchor and then INHERITED the
    # previous run's `q0Value`, which was the superseded muon pin A -- a
    # Q0_FLIP manufactured by the stamping path, on a witness whose numbers were
    # correct. `comparison` is also the one label the anchor audit can VERIFY
    # rather than take on trust: it names its legs and each is re-checked
    # against its canonical pin (bean qou-1c4y).
    out = wb.save(q0_comparison(
        muon=q_m, proton=q_p,
        reason=("measures the cross-anchor RIGIDITY of the 3-rung Habiro "
                "candidate: the same closed form is evaluated at both pins and "
                "its swing compared to the empirical c_3 swing, so both pins "
                "are read deliberately and each is reported under its own key")))
    print()
    print(f"✓ Witness: {out.name}  ({len(wb.assertions)} assertions, "
          f"{'all passed' if all(a.passed for a in wb.assertions) else 'FAILURES'})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
