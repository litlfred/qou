#!/usr/bin/env python3
# polynomial_q_not_applicable: eigen-phase / Reeb-rotation diagnostic, not a
# Jones-polynomial evaluation.
"""
H₂O bond-angle KNOT-HIERARCHY corrections — Reeb-rotation framework.

Owner direction (2026-06-09): the bond angle is set by a KNOT HIERARCHY —
"first knot sets the first approx of the angle, higher-order knots adjust
it appropriately" — with the **knot operator acting as a torsion / rotation
on the Reeb bundle** (non-abelian Stokes / Yekutieli holonomy; the Hecke
quadratic relation σ²=hσ+1 and det σ=−1 fix the rotation; the GB / jet-order
filtration ranks the knots). This probe grounds that program with the
concrete computed quantities and reports an honest assessment (NO fitting).

LEADING TERM (first knot). The trace-weighted VSEPR angle
(`h2o_bond_angle_magnitude_vsepr.py`, on main) gives θ₀-leading ≈ 107.19°
from the leading Hecke elements (bond = σ, lone = e⁻ = σ₀σ₁σ₀). Observed
104.5°, so the residual to explain is ≈ 2.7°.

CANDIDATE CORRECTION (next knot = figure-eight 4₁). Per
`figure-eight-reeb-rotation.md`, the knot operator
M_{4₁} = (σ₁σ₂⁻¹)² on V_{(2,1)} has unit-modulus eigenvalues e^{±iθ} — a
genuine Reeb rotation, with σ⁻¹ = σ − h from the quadratic relation. This
script computes θ_{4₁} and the per-element Reeb phases of the bond (σ) and
lone (e⁻) operators.

HONEST FINDING (reported, not fitted).
  • θ_{4₁} ≈ 117° is the LEPTON-MIXING rotation (the m_μ mechanism, large) —
    it is NOT the ≈2.7° bond-angle residual, and no clean ratio gives 2.7°
    without fitting. So the correction is NOT the next knot's *raw* rotation.
  • The bond operator σ on V_{(2,1)} is in the GROWTH channel (real
    eigenvalues q, −q⁻¹, |λ|≠1 → NO Reeb phase); the rotation channel only
    opens for alternating (figure-eight-type) sub-braids. Hence the angular
    correction must be the Reeb-PHASE DIFFERENCE between the lone sub-braid
    (dressed into the rotation channel) and the bond sub-braid — the same
    Δ-structure that gave the SIGN (Δtr = hz²). Computing that difference
    needs the bond/lone braids dressed with the 4₁ alternating block, i.e.
    an H₄⁺ seminormal compute — partly blocked here by the missing Rust
    kernel (pyhecke_native). That is the concrete next step, not a fit.

Refs: figure-eight-reeb-rotation.md; three-knot-jet-order-independence.md
(GB/jet-order filtration + Yekutieli non-abelian-Stokes holonomy);
h2o_bond_angle_magnitude_vsepr.py (leading term); reeb_rotation_pn_test.py
(Reeb-phase machinery).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

from decimal import Decimal
import sys
from pathlib import Path

import mpmath as mp

_HERE = Path(__file__).resolve().parent
if str(_HERE) not in sys.path:
    sys.path.insert(0, str(_HERE))
import _path_bridge  # noqa: F401
from _precision import fmt, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from hecke_characters import build_seminormal_matrices_mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import q_at  # noqa: E402

q0 = q_at(DPS)
h = q0 - mp.mpf(1) / q0

UNIT_TOL = mp.mpf("1e-60")
LEADING_DEG_STR = "107.19"   # trace-weighted VSEPR leading angle (on main)
OBSERVED_DEG_STR = str(_NI.ANGLE_H2O_HOH_DEG_TEXTBOOK)
LEADING_DEG = mp.mpf(LEADING_DEG_STR)
OBSERVED_DEG = mp.mpf(OBSERVED_DEG_STR)


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 20))


def _clamp_pm1(x: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    if x > one:
        return one
    if x < -one:
        return -one
    return x


def _phases_2x2(M: mp.matrix):
    """Exact quadratic eigenvalues and unit-modulus check for a 2x2 mp.matrix."""
    tr = M[0, 0] + M[1, 1]
    det = M[0, 0] * M[1, 1] - M[0, 1] * M[1, 0]
    disc = tr * tr - mp.mpf(4) * det
    root = mp.sqrt(mp.mpc(disc))
    half = mp.mpf(1) / 2
    ev = [(mp.mpc(tr) + root) * half, (mp.mpc(tr) - root) * half]
    mod = [abs(z_ev) for z_ev in ev]
    is_rot = bool(all(abs(m - mp.mpf(1)) < UNIT_TOL for m in mod))
    return ev, mod, is_rot, mp.re(tr)


def main() -> None:
    # Witness built up front so durationMs covers the compute (per review).
    w = WitnessBuilder("h2o-angle-knot-correction", engine="mpmath")
    sigmas, dim, _ = build_seminormal_matrices_mp((2, 1), q0)   # V_(2,1), dim 2
    s1, s2 = sigmas[0], sigmas[1]
    I = mp.eye(dim)
    s2inv = s2 - h * I                              # σ⁻¹ = σ − h (σ²=hσ+1)

    # figure-eight knot operator M_{4₁} = (σ₁σ₂⁻¹)²
    step = s1 * s2inv
    M41 = step * step
    ev41, mod41, rot41, tr41 = _phases_2x2(M41)
    theta41 = mp.degrees(mp.acos(_clamp_pm1(tr41 / 2)))

    # leading bond (σ) and lone (e⁻ = σ₁σ₂σ₁) operators on V_(2,1)
    bond = s1
    lone = s1 * s2 * s1
    evb, modb, rotb, _ = _phases_2x2(bond)
    evl, modl, rotl, trl = _phases_2x2(lone)
    theta_lone = mp.degrees(mp.acos(_clamp_pm1(trl / 2))) if rotl else None

    residual = LEADING_DEG - OBSERVED_DEG
    residual_str = "2.69"

    print("=" * 70)
    print("H₂O bond-angle knot-hierarchy correction — Reeb rotation")
    print("=" * 70)
    print(f"  q₀={_d(q0):.6f}  h={_d(h):.6f}  dim V_(2,1)={dim}")
    print(f"  leading (first knot) ≈ {LEADING_DEG_STR}°  observed {OBSERVED_DEG_STR}°  "
          f"residual {_d(residual):.2f}°")
    print(f"  θ_4₁ (figure-eight Reeb rotation) = {_d(theta41):.3f}°  "
          f"(rotation channel: {rot41})")
    print(f"  bond σ  |λ|={[f'{_d(m):.4f}' for m in modb]}  rotation={rotb}  "
          f"(growth → no Reeb phase)")
    print(f"  lone e⁻ |λ|={[f'{_d(m):.4f}' for m in modl]}  rotation={rotl}")
    print(f"  → θ_4₁ ({_d(theta41):.1f}°) is the lepton-mixing rotation, NOT the "
          f"{_d(residual):.1f}° correction; correction = bond↔lone Reeb-phase Δ "
          f"at the alternating level (H₄⁺, Rust-kernel-blocked here).")

    w.set_description(
        "H₂O bond-angle knot-hierarchy correction probe (Reeb-rotation "
        "framework). Computes the figure-eight Reeb rotation θ_4₁ on V_(2,1) "
        "(=117°, lepton-mixing) and the growth/rotation split of the leading "
        "bond (σ) and lone (e⁻) operators. Honest finding: the residual ≈2.7° "
        "is NOT the next knot's raw rotation; it is the bond↔lone Reeb-phase "
        "difference at the alternating-knot level (H₄⁺ compute, blocked by the "
        "missing Rust kernel). No fitting. Owner's knot-hierarchy direction."
    )
    w.set_content_block("prop:h2o-bond-angle-shift")
    w.add_parameter("q", _fmt(q0))
    w.add_parameter("h", _fmt(h))
    w.add_data("leading_angle_deg", LEADING_DEG_STR)
    w.add_data("observed_angle_deg", OBSERVED_DEG_STR)
    w.add_data("residual_deg", residual_str)
    w.add_data("theta_4_1_reeb_rotation_deg", _fmt(theta41))
    w.add_data("theta_4_1_eigenvalues_real", [_fmt(mp.re(x)) for x in ev41])
    w.add_data("theta_4_1_eigenvalues_imag", [_fmt(mp.im(x)) for x in ev41])
    w.add_data("bond_sigma_is_rotation_channel", rotb)
    w.add_data("bond_sigma_abs_eigs", [_fmt(x) for x in modb])
    w.add_data("lone_e_minus_is_rotation_channel", rotl)
    w.add_data("lone_e_minus_abs_eigs", [_fmt(x) for x in modl])
    w.add_data("theta_e_minus_lone_reeb_deg", _fmt(theta_lone) if theta_lone is not None else None)
    w.add_assertion(
        "figure-eight knot operator is a Reeb rotation (unit-modulus eigs)",
        computed=rot41, expected=True,
        source="M_4₁=(σ₁σ₂⁻¹)² on V_(2,1); σ⁻¹=σ−h; det=−1 ⇒ e^{±iθ}",
    )
    w.add_assertion(
        "bond operator σ is in the growth channel, not the rotation channel",
        computed=(not rotb), expected=True,
        source="σ eigenvalues q, −q⁻¹ are real with |λ|≠1 — no Reeb phase; "
               "the rotation correction needs alternating (4₁) dressing",
    )
    w.add_data(
        "finding",
        f"θ_4₁ = {_d(theta41):.2f}° (figure-eight Reeb rotation, lepton-mixing) is "
        f"NOT the {_d(residual):.2f}° bond-angle residual and no clean ratio "
        "yields it without fitting. The bond σ is growth (|λ|≠1, no phase); "
        "the rotation channel opens only for alternating sub-braids, so the "
        "angular correction is the bond↔lone Reeb-PHASE DIFFERENCE at the 4₁ "
        "level (mirrors Δtr=hz² for the sign). That difference needs the "
        "bond/lone braids dressed with the figure-eight block — an H₄⁺ "
        "seminormal compute, partly blocked by the missing Rust kernel. "
        "Concrete next step (non-abelian Stokes holonomy difference), not a fit.",
    )
    w.save()
    print("Done. Witness saved (h2o-angle-knot-correction).")


if __name__ == "__main__":
    main()
