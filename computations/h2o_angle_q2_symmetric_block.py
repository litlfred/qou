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
from _precision import fmt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
import sympy as sp  # noqa: E402
from hoefsmit_symbolic import Q as Q_SYM, build_seminormal_matrices_symbolic  # noqa: E402
from molecular_angle_master_table import h2o_X  # noqa: E402

WORK_DPS = 100       # working precision (as molecular_angle_master_table)
SERIAL_DIGITS = 80   # significant digits written to the witness

THETA_OBS = _NI.ANGLE_H2O_HOH_DEG_TEXTBOOK


def vsepr_angle_q2(q):
    """H₂O bond angle (degrees) at lone/bond weight ratio q², Coulomb n = 1.

    Closed form, no search (owner 2026-12-11, "why search, not exact?";
    bean qou-7k0l). With bond weight 1 and lone weight q², the energy is
    q⁻² times the `molecular_angle_master_table` H₂O energy (bond q, lone q³),
    so the stationary point is the same: X = cos²(HOH/2) is the real root of
    48Q²X³ + (−136Q²+40Q−1)X² + (123Q²+12Q)X − 36Q² with Q = q⁴, and
    cos(HOH) = 2X − 1. The global-minimum check is the master table's.
    """
    X, _disc = h2o_X(q)
    if not 0 < X < 1:
        raise ValueError("closed-form H2O root left (0, 1)")
    return mp.acos(2 * X - 1) * 180 / mp.pi


def _at_q(expr, q):
    """An exact rational function of q (sympy, in Q_SYM) evaluated at the mpf q."""
    num, den = sp.fraction(sp.together(expr))
    p_num, p_den = sp.Poly(num, Q_SYM), sp.Poly(den, Q_SYM)
    return mp.polyval([mp.mpf(int(c.p)) / int(c.q) for c in p_num.all_coeffs()], q) / \
        mp.polyval([mp.mpf(int(c.p)) / int(c.q) for c in p_den.all_coeffs()], q)


def _s(x):
    return fmt(x, dps=SERIAL_DIGITS)


def main() -> None:
    with mp.workdps(WORK_DPS):
        _main()


def _main() -> None:
    w = WitnessBuilder("h2o-angle-q2-symmetric-block", engine="python")
    q = q_at(WORK_DPS)   # proton pin, as before (q0_anchor_manifest: physical_proton)
    obs = mp.mpf(str(THETA_OBS))

    print("=" * 72)
    print("H₂O angle — q² lone/bond ratio from the SYMMETRIC Wedderburn block")
    print("=" * 72)
    print(f"  q = {q:.8f}   q² = {q**2:.8f}")
    print(f"  {'block λ⊢3':>14}{'dim':>5}{'σ ↦':>12}{'e⁻=σ₀σ₁σ₀ ↦':>18}"
          f"{'lone/bond':>12}")

    block_ratios = {}
    block_vals = {}
    block_exprs = {}
    for shape, name in [((3,), "sym V(3)"), ((2, 1), "std V(2,1)"),
                        ((1, 1, 1), "alt V(1,1,1)")]:
        sig, dim = build_seminormal_matrices_symbolic(shape)
        s0, s1 = sig[0], sig[1]
        tb_x = sp.factor(sp.simplify((s0).trace()))
        tl_x = sp.factor(sp.simplify((s0 * s1 * s0).trace()))
        ratio_x = sp.factor(sp.simplify(tl_x / tb_x)) if tb_x != 0 else sp.Integer(0)
        block_exprs[name] = ratio_x
        tb, tl, ratio = _at_q(tb_x, q), _at_q(tl_x, q), _at_q(ratio_x, q)
        block_ratios[name] = {"dim": int(dim),
                              "sigma_trace": _s(tb),
                              "e_minus_trace": _s(tl),
                              "lone_over_bond": _s(ratio),
                              "lone_over_bond_exact": str(ratio_x)}
        block_vals[name] = ratio
        print(f"  {name:>14}{dim:>5}{tb:>12.5f}{tl:>18.5f}"
              f"{ratio:>12.5f}")

    r_sym = block_vals["sym V(3)"]
    exact = sp.simplify(block_exprs["sym V(3)"] - Q_SYM ** 2) == 0
    theta_q2 = vsepr_angle_q2(q)

    print()
    print(f"  SYMMETRIC block (C₂ᵥ projector selects it): σ↦q, e⁻↦q³ ⇒ "
          f"lone/bond = q³/q = q² = {q**2:.6f}")
    print(f"  numerical sym ratio {r_sym:.8f}  =? q² {q**2:.8f}  → EXACT: {exact}")
    print(f"  VSEPR angle at the DERIVED r=q² (Coulomb n=1): θ = {theta_q2:.3f}° "
          f"(observed {THETA_OBS}°, miss {theta_q2-obs:+.3f}°)")
    print(f"  → ratio q² is kernel-INDEPENDENT (a Hecke-eigenvalue ratio); only "
          f"the {theta_q2-obs:+.2f}° residual is kernel/geometry.")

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
    w.add_data("sym_block_ratio", _s(r_sym))
    w.add_data("sym_ratio_equals_q2_exact", bool(exact))
    w.add_data("theta_at_r_eq_q2_deg", _s(theta_q2))
    w.add_data("theta_method", "closed form: real Cardano root of the master-table H2O cubic at Q = q^4 (no search)")
    w.add_data("observed_deg", _s(obs))
    w.add_data("residual_deg", _s(theta_q2 - mp.mpf(str(THETA_OBS))))
    w.add_assertion(
        "symmetric-block lone/bond ratio = q² exactly",
        computed=bool(exact), expected=True,
        source="trivial rep σ_i↦q ⇒ e⁻=σ₀σ₁σ₀↦q³, σ↦q, ratio q³/q=q²; "
               "checked as an identity of rational functions of q on the symbolic Hoefsmit seminormal block",
    )
    w.add_assertion(
        "only the symmetric block (the C₂ᵥ-selected one) gives q²",
        computed=bool(sp.simplify(block_exprs["alt V(1,1,1)"] - Q_SYM ** -2) == 0
                      and block_exprs["std V(2,1)"] == 0),
        expected=True,
        source="alt→q⁻², std→0; the symmetric block is singled out",
    )
    w.add_data(
        "finding",
        f"DERIVED: w_lone/w_bond = q² = {q**2:.6f} on the symmetric Wedderburn "
        "block that the C₂ᵥ assembly projector selects (σ↦q ⇒ e⁻↦q³). This is "
        "a ratio of Hecke eigenvalues — kernel-independent, not fitted. The "
        f"VSEPR angle at r=q² is {theta_q2:.2f}° vs observed {THETA_OBS}° "
        f"({theta_q2-obs:+.2f}°); the residual is the VSEPR-kernel + "
        "points-on-a-sphere approximation, not the ratio. Promotes the "
        "owner's q² lever from a Coulomb-conditional near-match to a derivation.",
    )
    w.save()
    print("\nDone. Witness saved (h2o-angle-q2-symmetric-block).")


if __name__ == "__main__":
    main()
