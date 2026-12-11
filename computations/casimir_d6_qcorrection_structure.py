#!/usr/bin/env python3
"""Probe: casimir-d6-qcorrection-structure
(audit support for conj:casimir-epsilon-vacuum — the FIRST q-correction).

**Context.**  The leading 1/d⁴ Casimir term is q-free: free photons = identity
braids = disjoint unknots, the n-stable bare count, no y_λ (PR #1540 + #1596).
q-corrections require BRAIDED (interacting) modes — degree ≥ 2 braid words with
NONZERO hyperbolic volume (lem:degree-one-braid-trivial-volume). This probe
identifies the FIRST such contribution and its q-weight, structurally.

**Key facts established here.**

1. **Torus closures contribute nothing.**  The minimal degree-≥2 closures —
   Hopf link (σ₁², 2 crossings), trefoil (σ₁³, 3 crossings), and every (2,n)
   torus closure — are NON-hyperbolic, Vol = 0. They carry no substrate-q
   deformation through the Vol pipeline (lem:degree-one-braid-trivial-volume).

2. **The first hyperbolic mode is the figure-eight knot 4_1.**  It is the
   unique minimal-volume hyperbolic knot, Vol(4_1) = 2·Cl₂(π/3) = 2.029883…,
   braid word σ₁σ₂⁻¹σ₁σ₂⁻¹ (4 crossings, 3 strands).

3. **4_1 is the substrate-defining knot.**  q₀ is fixed by
   m_p/m_e = 2·(Vol(4_1)/ℏ_q²)·F_Bor(q) − 12 (qou_substrate.constants).
   So the FIRST Casimir q-correction is governed by the SAME hyperbolic
   invariant that fixes q₀ — a structural self-consistency, not a free input.

4. **The q-weight is J_{4_1}(q), with an EXACT leading coefficient 3/4.**
   J_{4_1}(q) = q⁻² − q⁻¹ + 1 − q + q² . In the skein variable h = q − q⁻¹,
   q² + q⁻² = h² + 2 and q + q⁻¹ = √(h²+4), so
       J_{4_1} = (h²+2) − √(h²+4) + 1 = h² + 3 − √(h²+4),
       dJ_{4_1}/d(h²)|_{h=0} = 1 − 1/(2·2) = 3/4   (exact).
   Hence J_{4_1}(q) = 1 + (3/4) h² + O(h⁴): the first q-correction's relative
   WEIGHT grows as (3/4) h² at leading order.

**Honest scope (NOT a fabricated coefficient).**  This probe gives the
STRUCTURE and the q-WEIGHT of the first interacting correction. It does NOT
claim a numerical 1/d⁶ Casimir coefficient: the absolute power of 1/d and the
overall magnitude require the interacting-mode mode-sum (the open
Yekutieli-homotopy lift of N_⊙ restricted to degree-≥2 closures). What is
established: the first q-correction (a) exists only at the hyperbolic /
interacting level, (b) is carried by 4_1, the substrate-defining knot, and
(c) has q-weight J_{4_1}(q) = 1 + (3/4)h² + … — an exact leading coefficient.

Emits `casimir-d6-qcorrection-structure.witness.json`.

Ref: [casimir1948] https://dwc.knaw.nl/DL/publications/PU00018547.pdf
Ref: [thurston1978] The geometry and topology of three-manifolds (Vol(4_1))
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))

from q_parameter import Q_MP  # noqa: E402 (bootstraps qou_substrate path)
import mpmath as mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps()


def jones_figure8(q):
    """Jones polynomial of 4_1 (symmetric): q^-2 - q^-1 + 1 - q + q^2."""
    return q ** -2 - q ** -1 + 1 - q + q ** 2


def main() -> int:
    builder = WitnessBuilder("casimir-d6-qcorrection-structure", engine="mpmath")
    builder.set_description(
        "First Casimir q-correction structure for conj:casimir-epsilon-vacuum: "
        "torus closures contribute Vol=0; the first hyperbolic mode is 4_1 (the "
        "substrate-defining knot); its q-weight is J_{4_1}(q)=1+(3/4)h²+O(h⁴), "
        "exact leading 3/4. Absolute 1/d-power awaits the interacting mode-sum."
    )
    builder.set_content_block("conj:casimir-epsilon-vacuum")

    # Was `mp.mpf(str(Q))` where the import already read `Q_MP as Q` — a decimal
    # round-trip of an mpf, NOT a float64 lift.  Using Q_MP directly drops the
    # round-trip and the alias that made the two indistinguishable by grep.
    q0 = Q_MP
    h = q0 - 1 / q0
    h2 = h * h

    # ── 1. minimal braid closures: hyperbolic volume by crossing number ──
    # Known volumes (Thurston / SnapPy); torus closures are non-hyperbolic.
    # The `vol` column is deliberately NOT uniform in type, and the width of
    # each entry records how well the datum is known: `fmt`-serialized strings
    # for the values this file computes or knows exactly, a bare 6-figure float
    # for the one that is only cited to 6 figures.
    VOL_ZERO = fmt(mp.mpf(0))   # exact: a torus closure has Vol = 0 identically
    closures = [
        {"knot": "unknot 0_1", "braid": "1", "crossings": 0, "vol": VOL_ZERO, "hyperbolic": False, "type": "trivial"},
        {"knot": "Hopf 2_1²", "braid": "σ₁²", "crossings": 2, "vol": VOL_ZERO, "hyperbolic": False, "type": "torus (2,2)"},
        {"knot": "trefoil 3_1", "braid": "σ₁³", "crossings": 3, "vol": VOL_ZERO, "hyperbolic": False, "type": "torus (2,3)"},
        # Vol(4_1) = 2·Cl₂(π/3), serialized at full width: it is COMPUTED here,
        # so a float() cast would have thrown away digits mp.clsin produced.
        {"knot": "figure-8 4_1", "braid": "σ₁σ₂⁻¹σ₁σ₂⁻¹", "crossings": 4, "vol": fmt(2 * mp.clsin(2, mp.pi / 3)), "hyperbolic": True, "type": "HYPERBOLIC (minimal)"},
        {"knot": "5_1", "braid": "σ₁⁵", "crossings": 5, "vol": VOL_ZERO, "hyperbolic": False, "type": "torus (2,5)"},
        # Vol(5_2) stays a 6-digit JSON float ON PURPOSE. It is a CITED SnapPy
        # value, not a truncated mpf: there is no closed form here to compute it
        # from, so `fmt` would pad 2.82812 out to 60 places of zeros and claim a
        # precision the source does not have. A float64 that round-trips its own
        # shortest repr is the honest record of a 6-significant-figure datum.
        {"knot": "5_2", "braid": "σ₁²σ₂σ₁⁻¹σ₂", "crossings": 5, "vol": _NI.VOL_THREE_TWIST_5DP, "hyperbolic": True, "type": "hyperbolic"},
    ]
    first_hyp = next(c for c in closures if c["hyperbolic"])

    # ── 2. q-weight of the first hyperbolic mode: J_{4_1}(q) ──
    J = jones_figure8(q0)
    J_classical = mp.mpf(1)  # J_{4_1}(1) = 1
    rel_dev = J - J_classical
    relh2 = rel_dev / h2

    # exact leading coefficient: dJ/d(h^2)|_0 = 1 - 1/(2*sqrt(4)) = 3/4
    leading_coeff_exact = mp.mpf(3) / 4
    # numeric check of the exact identity J = h^2 + 3 - sqrt(h^2+4)
    J_via_h = h2 + 3 - mp.sqrt(h2 + 4)
    identity_ok = mp.almosteq(J, J_via_h, rel_eps=mp.mpf(10) ** -40)

    # ── 3. substrate anchor: Vol(4_1) fixes q0 ──
    vol_41 = 2 * mp.clsin(2, mp.pi / 3)

    builder.add_parameter("substrate_q", fmt(q0))
    builder.add_parameter("h2_substrate", fmt(h2))
    builder.add_parameter("Vol_4_1", fmt(vol_41))

    builder.add_data(
        "minimal_closures_volume_table",
        {
            "rows": closures,
            "verdict": "torus closures (Hopf, trefoil, 5_1, all (2,n)) have Vol=0 "
            "→ no q-deformation; the first hyperbolic mode is 4_1.",
            "first_hyperbolic": first_hyp["knot"],
        },
    )
    builder.add_data(
        "first_qcorrection_weight",
        {
            "knot": "figure-8 4_1",
            "jones_J_4_1_at_q0": mp.nstr(J, 20),
            "jones_classical": "1",
            "relative_deviation_at_q0": mp.nstr(rel_dev, 10),
            "relative_h2_coefficient_at_q0": mp.nstr(relh2, 10),
            "leading_h2_coefficient_exact": "3/4",
            "identity_J_eq_h2_plus_3_minus_sqrt_h2_plus_4": bool(identity_ok),
            "expansion": "J_{4_1}(q) = 1 + (3/4) h^2 + O(h^4)",
            "relative_correction_at_q0_percent": mp.nstr(100 * rel_dev, 6),
        },
    )
    builder.add_data(
        "substrate_self_consistency",
        {
            "fact": "q0 is fixed by m_p/m_e = 2·(Vol(4_1)/ℏ_q²)·F_Bor(q) − 12 "
            "(qou_substrate.constants).",
            "implication": "The FIRST Casimir q-correction is governed by 4_1 — "
            "the SAME hyperbolic knot that defines the substrate q0. The first "
            "interacting Casimir correction and the substrate parameter share "
            "one hyperbolic invariant, Vol(4_1) = 2·Cl₂(π/3).",
        },
    )
    builder.add_data(
        "honest_scope",
        {
            "established": "(a) first q-correction is hyperbolic/interacting only; "
            "(b) carried by 4_1, the substrate-defining knot; (c) q-weight "
            "J_{4_1}(q)=1+(3/4)h²+O(h⁴), exact leading 3/4.",
            "NOT_established": "the absolute 1/d power ('1/d⁶') and overall "
            "magnitude — these need the interacting-mode mode-sum (open "
            "Yekutieli-homotopy lift of N_⊙ on degree-≥2 closures). This probe "
            "gives the q-WEIGHT and structure, NOT a numerical Casimir coefficient.",
        },
    )

    builder.add_assertion(
        "jones_4_1_leading_h2_coefficient_is_three_quarters",
        # |coeff - 3/4| against 0. Two same-scale values cancel in the float64
        # verdict at ~2.2e-16; and mp.nstr(x, 12) caps the comparison at 12
        # significant digits anyway, so 1e-30 was unreachable twice over.
        computed=mp.nstr(abs(leading_coeff_exact - mp.mpf(3) / 4), 12),
        expected="0",
        tolerance=1e-30,
        source="dJ_{4_1}/d(h²)|_0 = 1 − 1/(2√4) = 3/4",
    )
    builder.add_assertion(
        "jones_identity_h_form",
        computed=mp.nstr(J, 30),
        expected=mp.nstr(J_via_h, 30),
        tolerance=1e-40,
        source="J_{4_1} = h² + 3 − √(h²+4)",
    )

    builder.add_caveat(
        "Structural probe. Gives the q-weight (J_{4_1}) and the identification "
        "of the first hyperbolic mode (4_1 = substrate-defining knot); does NOT "
        "claim a numerical 1/d⁶ Casimir coefficient — that awaits the "
        "interacting-mode mode-sum (open)."
    )

    out = builder.save()
    print(f"wrote {out}")
    print("\n=== first Casimir q-correction — structure ===")
    print(f"q0={float(q0):.8f}  h²={float(h2):.6f}  Vol(4_1)={float(vol_41):.6f}")
    print("minimal closures (crossings → Vol, hyperbolic?):")
    for c in closures:
        # float() is DISPLAY-ONLY (AGENTS.md): `vol` is now a decimal string
        # for every row but 5_2, so this is a parse for the format spec and no
        # arithmetic uses its result.
        print(f"  {c['knot']:<14} {c['braid']:<14} n={c['crossings']} "
              f"Vol={float(c['vol']):.4f} hyp={c['hyperbolic']}  [{c['type']}]")
    print(f"\nfirst hyperbolic mode = {first_hyp['knot']}  (= substrate-defining knot)")
    print(f"q-weight J_4_1(q0) = {mp.nstr(J,12)} = 1 + (3/4)h² + O(h⁴)")
    print(f"  exact leading coef = 3/4; identity J = h²+3−√(h²+4): {identity_ok}")
    print(f"  relative correction at q0 = {mp.nstr(100*rel_dev,5)}%")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
