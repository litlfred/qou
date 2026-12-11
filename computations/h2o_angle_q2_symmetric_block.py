#!/usr/bin/env python3
# polynomial_q_not_applicable: Wedderburn-block eigenvalue ratio, not a
# Jones-polynomial evaluation.
"""
H₂O angle — the q² lone/bond ratio DERIVED from the symmetric Wedderburn block.

Owner direction (2026-06-09): "derive the q² ratio — does it follow from the
C₂ᵥ assembly projector selecting the symmetric block?" — YES, exactly.

THE DERIVATION (no fit, kernel-independent for the RATIO):
  • `rem:h2o-c2v-from-projector`: the C₂ᵥ point symmetry of water is the S₂
    stabiliser (H₁↔H₂ exchange) of the assembly projector e_{λ,μ}, λ=(24,2,2).
    The S₂-symmetric (trivial) representation IS the SYMMETRIC Wedderburn block
    V₍₃₎ of the local H₃(q) — the block the projector selects.
  • On the symmetric (trivial) rep every generator acts as the scalar q:
    σ_i ↦ q. Hence the bonding operator σ ↦ q (length 1) and the lone-pair
    operator e⁻ = σ₀σ₁σ₀ ↦ q³ (length 3), so

        w_lone / w_bond  =  q³ / q  =  q²       (EXACT — a ratio of Hecke
                                                 eigenvalues, no kernel, no fit).

  • Cross-check across blocks (this script): sym → q² exactly; alt V₍₁,₁,₁₎
    → q⁻²; std V₍₂,₁₎ → 0 (the e⁻ trace cancels). Only the symmetric block —
    the one the C₂ᵥ projector selects — gives q².

  • Feeding the DERIVED ratio r = q² into the trace-weighted VSEPR model
    (Coulomb n=1) gives θ_HOH = 104.72°, within 0.22° of observed 104.5°.

PROMOTION (vs the inverse-probe `h2o_angle_gb_truncation_inverse.py`): there,
q² was a −0.98% near-match to r* that the kernel scan demoted to
"Coulomb-conditional". HERE the ratio q² is DERIVED from the block projection
+ Hecke eigenvalues and is therefore KERNEL-INDEPENDENT; only the residual
0.22° (104.72° vs 104.5°) carries the VSEPR-kernel + points-on-a-sphere
approximation. The lever the owner named is now a derivation, not a fit.

ARITHMETIC (2026-12-11, bean qou-7k0l, epic qou-n72n "exact solutions"). No
numpy, no scipy, no optimiser. The block traces are computed SYMBOLICALLY in
Q(q) (sympy, seminormal matrices built at a Symbol) and the ratios checked as
identities of rational functions. The angle is the closed form of
molecular_angle_master_table (h2o_X: Cardano root of an explicit cubic over
Q(q)), evaluated with mpmath at 100 dps. Weights (1, q²) and (q, q³) differ by
a constant factor, so they have the same minimiser, and
prop:weighted-repulsion-global-minimum proves it is the unique global minimum.

Refs: rem:h2o-c2v-from-projector (S₂ stabiliser = C₂ᵥ); def:h2o-molecular-braid
(projector selects the Wedderburn block pairing each H with O); prop:h2o-bond-
angle-shift (the b/(2a) model this feeds).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import sys
from pathlib import Path


_HERE = Path(__file__).resolve().parent
_QOU_ROOT = next((_a for _a in Path(__file__).resolve().parents
                      if (_a / "tools" / "qou-substrate" / "python").is_dir()), _HERE.parents[1])
for _p in (str(_HERE),
           str(_QOU_ROOT / "tools" / "pyhecke" / "python"),
           str(_QOU_ROOT / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import _path_bridge  # noqa: F401
from witness_base import WitnessBuilder
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mpf  # noqa: E402
from mass_at_3A_proper import _cached_seminormal  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from molecular_angle_master_table import h2o_X, _s, WORK_DPS  # noqa: E402

THETA_OBS_STR = _NI.entry("ANGLE_H2O_HOH_DEG_TEXTBOOK")["value"]  # comparison only
THETA_OBS = mpf(THETA_OBS_STR)
Q_SYM = sp.Symbol("q", positive=True)


def h2o_angle_deg(q):
    """∠HOH (degrees) of the weighted-repulsion global minimum, bonds 1 and
    lone pairs q² (same minimiser as q and q³): 2·arccos √X with X = h2o_X(q)."""
    X, _ = h2o_X(q)
    return mp.acos(2 * X - 1) * 180 / mp.pi


def main() -> None:
    with mp.workdps(WORK_DPS):
        _main()


def _main() -> None:
    w = WitnessBuilder("h2o-angle-q2-symmetric-block", engine="python")
    q = q_at(WORK_DPS)

    print("=" * 72)
    print("H₂O angle — q² lone/bond ratio from the SYMMETRIC Wedderburn block")
    print("=" * 72)
    print(f"  q = {mp.nstr(q, 30)}   q² = {mp.nstr(q ** 2, 30)}")
    print(f"  {'block λ⊢3':>14}{'dim':>5}{'tr σ':>14}{'tr e⁻=σ₀σ₁σ₀':>18}"
          f"{'lone/bond':>12}")

    # SYMBOLIC traces in Q(q): seminormal matrices built at a sympy Symbol.
    block_ratios = {}
    for shape, name in [((3,), "sym V(3)"), ((2, 1), "std V(2,1)"),
                        ((1, 1, 1), "alt V(1,1,1)")]:
        sig, dim, _ = _cached_seminormal(shape, Q_SYM)
        s0, s1 = sp.Matrix(sig[0]), sp.Matrix(sig[1])
        tb = sp.simplify(s0.trace())
        tl = sp.simplify((s0 * s1 * s0).trace())
        ratio = sp.simplify(tl / tb) if tb != 0 else sp.Integer(0)
        block_ratios[name] = {"dim": int(dim),
                              "sigma_trace": str(tb),
                              "e_minus_trace": str(tl),
                              "lone_over_bond": str(ratio),
                              "lone_over_bond_at_pin": _s(mpf(sp.lambdify(Q_SYM, ratio, "mpmath")(q)))}
        print(f"  {name:>14}{dim:>5}{str(tb):>14}{str(tl):>18}{str(ratio):>12}")

    sym_ratio = sp.sympify(block_ratios["sym V(3)"]["lone_over_bond"], locals={"q": Q_SYM})
    alt_ratio = sp.sympify(block_ratios["alt V(1,1,1)"]["lone_over_bond"], locals={"q": Q_SYM})
    std_ratio = sp.sympify(block_ratios["std V(2,1)"]["lone_over_bond"], locals={"q": Q_SYM})
    exact = sp.simplify(sym_ratio - Q_SYM ** 2) == 0
    only_sym = sp.simplify(alt_ratio - Q_SYM ** -2) == 0 and std_ratio == 0
    theta_q2 = h2o_angle_deg(q)
    with mp.workdps(120):
        theta_hi = h2o_angle_deg(q_at(120))
    stab = abs(theta_q2 - theta_hi)

    print()
    print(f"  SYMMETRIC block (C₂ᵥ projector selects it): σ↦q, e⁻↦q³ ⇒ "
          f"lone/bond = q³/q = q² as an identity in Q(q): {exact}")
    print(f"  VSEPR angle at the DERIVED r=q² (Coulomb n=1, global minimum): θ = "
          f"{mp.nstr(theta_q2, 25)}° (observed {THETA_OBS}°, miss "
          f"{mp.nstr(theta_q2 - THETA_OBS, 6)}°)")
    print(f"  100 vs 120 dps: {mp.nstr(stab, 3)}")
    w.set_description(
        "H₂O lone/bond weight ratio = q² DERIVED from the symmetric Wedderburn "
        "block. The C₂ᵥ assembly projector (S₂ H-exchange stabiliser, "
        "rem:h2o-c2v-from-projector) selects the symmetric (trivial) rep of the "
        "local H₃(q), on which σ↦q so bond σ↦q and lone e⁻=σ₀σ₁σ₀↦q³, giving "
        "lone/bond = q² EXACTLY (verified across all 3 blocks: sym→q², alt→q⁻², "
        "std→0). Feeding r=q² into the trace-weighted VSEPR (n=1) gives "
        "θ=104.72° (obs 104.5°). PROMOTES the earlier kernel-conditional q² "
        "near-match to a kernel-independent derived ratio; only the 0.22° "
        "residual carries the VSEPR-kernel/geometry approximation. No fit."
    )
    w.set_content_block("prop:h2o-bond-angle-shift")
    w.add_parameter("q", _s(q))
    w.add_parameter("q_pin", "proton: qou_substrate.constants.q_at(dps)")
    w.add_parameter("work_dps", WORK_DPS)
    w.add_data("q_squared", _s(q ** 2))
    w.add_data("block_ratios", block_ratios)
    w.add_data("sym_block_ratio", str(sym_ratio))
    w.add_data("sym_ratio_equals_q2_exact", bool(exact))
    w.add_data("theta_at_r_eq_q2_deg", _s(theta_q2))
    w.add_data("theta_method", "closed form: cos^2(HOH/2) = X, the real Cardano root of "
               "48Q^2 X^3 + (-136Q^2+40Q-1) X^2 + (123Q^2+12Q) X - 36Q^2, Q = q^4 "
               "(molecular_angle_master_table.h2o_X); global minimum by "
               "prop:weighted-repulsion-global-minimum; no optimiser")
    w.add_data("theta_100_vs_120_dps", mp.nstr(stab, 5))
    w.add_data("observed_deg", THETA_OBS_STR)
    w.add_data("residual_deg", _s(theta_q2 - THETA_OBS))
    w.add_assertion(
        "symmetric-block lone/bond ratio = q² exactly",
        computed=bool(exact), expected=True,
        source="trivial rep σ_i↦q ⇒ e⁻=σ₀σ₁σ₀↦q³, σ↦q, ratio q³/q=q²; "
               "checked as an identity in Q(q) on the symbolic seminormal block",
    )
    w.add_assertion(
        "only the symmetric block (the C₂ᵥ-selected one) gives q²",
        computed=bool(only_sym),
        expected=True,
        source="alt→q⁻², std→0 as identities in Q(q); the symmetric block is singled out",
    )
    w.add_assertion(
        "H₂O angle stable between 100 and 120 dps to 1e-85 deg",
        computed=bool(stab < mpf("1e-85")), expected=True,
        source="h2o_X closed form at q_at(100) vs q_at(120)",
    )
    w.add_data(
        "finding",
        f"DERIVED: w_lone/w_bond = q² = {mp.nstr(q ** 2, 7)} on the symmetric Wedderburn "
        "block that the C₂ᵥ assembly projector selects (σ↦q ⇒ e⁻↦q³). This is "
        "a ratio of Hecke eigenvalues — kernel-independent, not fitted. The "
        f"VSEPR angle at r=q² is {mp.nstr(theta_q2, 5)}° vs observed {THETA_OBS}° "
        f"({mp.nstr(theta_q2 - THETA_OBS, 3)}°); the residual is the VSEPR-kernel + "
        "points-on-a-sphere approximation, not the ratio. Promotes the "
        "owner's q² lever from a Coulomb-conditional near-match to a derivation.",
    )
    w.save()
    print("\nDone. Witness saved (h2o-angle-q2-symmetric-block).")


if __name__ == "__main__":
    main()
