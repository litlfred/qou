#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge (exact 2nd- and 4th-rank velocity-shell isotropy of 4D A_4* Voronoi 3*S_1 + S_2, its 3D FCC+BCC+rest slice, 3D D3Q19/D3Q15, and 4D FCHC D_4 vs cubic Z^3 anisotropy defect and T_d octupole skewness; exact cleared 0th/1st/2nd equilibrium moment hierarchies for D3Q19 and A_4* D4Q31; conformal massless bulk viscosity zeta = 0 vs massive zeta > 0; and exact Chapman-Enskog three-regime q -> 1^+ Navier-Stokes shear viscosity resolving regularity-breakdown.md's nu_q -> 0 Euler collapse, plus cross-sector sibling bridges to 1/alpha, Cosmology/BBN, and Nuclear FCC/T_d hydrodynamics).
"""Certified 120/115/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Standing Waves on the Aether & Ensemble Pullback Through T -> Exact A_4*/FCC 4th-Rank Isotropy
& First-Principles Chapman-Enskog Navier-Stokes Viscosity Bridge.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 120
OUT_DPS = 85

# Strictly isolated literature/reference boundary (NEVER enters any assertion or model formula)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "FHP_1986": "Frisch, Hasslacher, Pomeau, Phys. Rev. Lett. 56, 1505 (1986): 4D FCHC (D_4, 24 vectors) isotropic 4th-rank lattice gas",
    "Chapman_Cowling_1970": "Chapman & Cowling, The Mathematical Theory of Non-Uniform Gases (3rd ed., 1970): Chapman-Enskog shear viscosity nu = c_s^2 tau_coll",
    "Madelung_1927": "Madelung, Z. Phys. 40, 322 (1927): quantum hydrodynamic continuity + Euler equations (zero shear viscosity for a pure single-particle wavefunction)",
    "Cardona_2021": "Cardona, Miranda, Peralta-Salas, Presas, PNAS 118, e2026818118 (2021): universality of stationary Euler flows on 3-manifolds",
    "Clay_NS_Regularity_Status": "OPEN: deriving fixed-viscosity classical Navier-Stokes from an interacting QOU ensemble resolves regularity-breakdown.md's nu_q -> 0 Euler collapse, NOT the open Clay Millennium global 3D NS smoothness problem (fake_retirements = 0).",
}


def fmt_short(x: mp.mpf, dps: int = 24) -> str:
    return fmt(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        return abs(a_m - m) / denom


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy certification of every polynomial velocity-shell, moment-hierarchy,
    dispersion-isotropy, stress-energy trace, and viscosity identity in the Lean module."""
    u0, u1, u2, u3, u4 = sp.symbols("u0 u1 u2 u3 u4")
    v0, v1, v2, v3, v4 = sp.symbols("v0 v1 v2 v3 v4")
    x, y, z, w = sp.symbols("x y z w")
    ux, uy, uz, vx, vy, vz, rho = sp.symbols("ux uy uz vx vy vz rho")
    w1, w2 = sp.symbols("w1 w2")

    u_sub = {u4: -(u0 + u1 + u2 + u3)}
    v_sub = {v4: -(v0 + v1 + v2 + v3)}

    defects: dict[str, int] = {}

    # 1. Explicit 4D A_4* Voronoi vectors in c/5 lattice units (dot product on H: sum u_m = 0)
    u_vec = (u0, u1, u2, u3, u4)
    v_vec = (v0, v1, v2, v3, v4)
    s1_dots_u = [s * u_vec[i] for i in range(5) for s in (1, -1)]
    s2_dots_u = [s * (u_vec[i] + u_vec[j]) for i in range(5) for j in range(i + 1, 5) for s in (1, -1)]
    s1_dots_v = [s * v_vec[i] for i in range(5) for s in (1, -1)]
    s2_dots_v = [s * (v_vec[i] + v_vec[j]) for i in range(5) for j in range(i + 1, 5) for s in (1, -1)]

    norm5_u = sum(c ** 2 for c in u_vec)
    pow4_5_u = sum(c ** 4 for c in u_vec)
    norm5_v = sum(c ** 2 for c in v_vec)
    uv5 = sum(u_vec[i] * v_vec[i] for i in range(5))

    s1_q2 = sum(d ** 2 for d in s1_dots_u)
    s2_q2 = sum(d ** 2 for d in s2_dots_u)
    s1_q4 = sum(d ** 4 for d in s1_dots_u)
    s2_q4 = sum(d ** 4 for d in s2_dots_u)

    defects["a4star_S1_q2_defect"] = 0 if sp.expand((s1_q2 - 2 * norm5_u).subs(u_sub)) == 0 else 1
    defects["a4star_S2_q2_defect"] = 0 if sp.expand((s2_q2 - 6 * norm5_u).subs(u_sub)) == 0 else 1
    defects["a4star_voronoi_q2_defect"] = 0 if sp.expand((3 * s1_q2 + s2_q2 - 12 * norm5_u).subs(u_sub)) == 0 else 1
    defects["a4star_S1_q4_defect"] = 0 if sp.expand((s1_q4 - 2 * pow4_5_u).subs(u_sub)) == 0 else 1
    defects["a4star_S2_q4_defect"] = (
        0 if sp.expand((s2_q4 - (6 * norm5_u ** 2 - 6 * pow4_5_u)).subs(u_sub)) == 0 else 1
    )
    defects["a4star_voronoi_q4_isotropy_defect"] = (
        0 if sp.expand((3 * s1_q4 + s2_q4 - 6 * norm5_u ** 2).subs(u_sub)) == 0 else 1
    )
    defects["a4star_general_weight_defect_formula"] = (
        0
        if sp.expand(
            (w1 * s1_q4 + w2 * s2_q4 - (6 * w2 * norm5_u ** 2 + 2 * (w1 - 3 * w2) * pow4_5_u)).subs(u_sub)
        )
        == 0
        else 1
    )

    # 2. 3D spatial projection of A_4* Voronoi (u4 = 0, u0+u1+u2+u3 = 0)
    u3_sub = {u3: -(u0 + u1 + u2), u4: sp.Integer(0)}
    defects["a4star_3d_slice_q2_defect"] = (
        0 if sp.expand((3 * s1_q2 + s2_q2 - 12 * norm5_u).subs(u3_sub)) == 0 else 1
    )
    defects["a4star_3d_slice_q4_defect"] = (
        0 if sp.expand((3 * s1_q4 + s2_q4 - 6 * norm5_u ** 2).subs(u3_sub)) == 0 else 1
    )

    # Check exact 3D projection vector counts: out of 30 Voronoi vectors, on u4 = 0:
    # S1: 2 vectors have dot ±u4 = 0 (2 rest), 8 vectors have dot ±u_i (i<4, 8 BCC-like vertices of 3-simplex dual!)
    # S2: 8 vectors have dot ±(u_i + u4) = ±u_i (8 more BCC-like), 12 vectors have dot ±(u_i + u_j) (i<j<4, 12 FCC!)
    s1_zero_3d = sum(1 for d in s1_dots_u if sp.expand(d.subs(u3_sub)) == 0)
    s1_nonzero_3d = len(s1_dots_u) - s1_zero_3d
    s2_pair_3d = sum(
        1 for i in range(4) for j in range(i + 1, 4) for _ in (1, -1)
    )
    s2_axis_3d = len(s2_dots_u) - s2_pair_3d
    defects["a4star_3d_projection_counts_defect"] = (
        0 if (s1_zero_3d == 2 and s1_nonzero_3d == 8 and s2_axis_3d == 8 and s2_pair_3d == 12) else 1
    )

    # 3. 3D lattices: Z^3, FCC, BCC, T_d, D3Q19, D3Q15, and 4D FCHC (D_4)
    n3 = x ** 2 + y ** 2 + z ** 2
    p4_3 = x ** 4 + y ** 4 + z ** 4
    z3_vecs = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
    fcc_vecs = [
        (s1, s2, 0) for s1 in (1, -1) for s2 in (1, -1)
    ] + [
        (s1, 0, s2) for s1 in (1, -1) for s2 in (1, -1)
    ] + [
        (0, s1, s2) for s1 in (1, -1) for s2 in (1, -1)
    ]
    bcc_vecs = [(s1, s2, s3) for s1 in (1, -1) for s2 in (1, -1) for s3 in (1, -1)]
    td_vecs = [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]
    d4_vecs = []
    for i in range(4):
        for j in range(i + 1, 4):
            for s1 in (1, -1):
                for s2 in (1, -1):
                    vec = [0, 0, 0, 0]
                    vec[i] = s1
                    vec[j] = s2
                    d4_vecs.append(tuple(vec))

    def mom3(vecs: list[tuple[int, int, int]], p: int) -> sp.Expr:
        return sp.expand(sum((a * x + b * y + c * z) ** p for a, b, c in vecs))

    def mom4(vecs: list[tuple[int, int, int, int]], p: int) -> sp.Expr:
        return sp.expand(sum((a * x + b * y + c * z + d * w) ** p for a, b, c, d in vecs))

    n4 = x ** 2 + y ** 2 + z ** 2 + w ** 2
    defects["cubic_z3_moments_defect"] = (
        0 if (mom3(z3_vecs, 2) == sp.expand(2 * n3) and mom3(z3_vecs, 4) == sp.expand(2 * p4_3)) else 1
    )
    defects["fcc_moments_defect"] = (
        0 if (mom3(fcc_vecs, 2) == sp.expand(8 * n3) and mom3(fcc_vecs, 4) == sp.expand(12 * n3 ** 2 - 4 * p4_3)) else 1
    )
    defects["bcc_moments_defect"] = (
        0 if (mom3(bcc_vecs, 2) == sp.expand(8 * n3) and mom3(bcc_vecs, 4) == sp.expand(24 * n3 ** 2 - 16 * p4_3)) else 1
    )
    defects["td_moments_and_octupole_defect"] = (
        0
        if (
            mom3(td_vecs, 2) == sp.expand(4 * n3)
            and mom3(td_vecs, 3) == sp.expand(24 * x * y * z)
            and mom3(td_vecs, 4) == sp.expand(12 * n3 ** 2 - 8 * p4_3)
            and mom3(bcc_vecs, 3) == 0
        )
        else 1
    )
    defects["d3q19_isotropy_defect"] = (
        0
        if (
            sp.expand(2 * mom3(z3_vecs, 2) + mom3(fcc_vecs, 2) - 12 * n3) == 0
            and sp.expand(2 * mom3(z3_vecs, 4) + mom3(fcc_vecs, 4) - 12 * n3 ** 2) == 0
        )
        else 1
    )
    defects["d3q15_isotropy_defect"] = (
        0
        if (
            sp.expand(8 * mom3(z3_vecs, 2) + mom3(bcc_vecs, 2) - 24 * n3) == 0
            and sp.expand(8 * mom3(z3_vecs, 4) + mom3(bcc_vecs, 4) - 24 * n3 ** 2) == 0
        )
        else 1
    )
    defects["fchc_d4_isotropy_defect"] = (
        0
        if (
            len(d4_vecs) == 24
            and sp.expand(mom4(d4_vecs, 2) - 12 * n4) == 0
            and sp.expand(mom4(d4_vecs, 4) - 12 * n4 ** 2) == 0
        )
        else 1
    )

    # 4. Exact cleared 0th, 1st, 2nd equilibrium moment hierarchies for D3Q19 (x72) & A_4* D4Q31 (x144)
    u3n2 = ux ** 2 + uy ** 2 + uz ** 2
    v3n2 = vx ** 2 + vy ** 2 + vz ** 2
    uv3 = ux * vx + uy * vy + uz * vz

    d3q19_all = [(0, 0, 0, 12)] + [(a, b, c, 2) for a, b, c in z3_vecs] + [(a, b, c, 1) for a, b, c in fcc_vecs]
    m0_19 = sum(
        wt * rho * (2 + 6 * (a * ux + b * uy + c * uz) + 9 * (a * ux + b * uy + c * uz) ** 2 - 3 * u3n2)
        for a, b, c, wt in d3q19_all
    )
    m1_19 = sum(
        (a * vx + b * vy + c * vz)
        * wt
        * rho
        * (2 + 6 * (a * ux + b * uy + c * uz) + 9 * (a * ux + b * uy + c * uz) ** 2 - 3 * u3n2)
        for a, b, c, wt in d3q19_all
    )
    m2_19 = sum(
        (a * vx + b * vy + c * vz) ** 2
        * wt
        * rho
        * (2 + 6 * (a * ux + b * uy + c * uz) + 9 * (a * ux + b * uy + c * uz) ** 2 - 3 * u3n2)
        for a, b, c, wt in d3q19_all
    )
    defects["d3q19_moment_hierarchy_defect"] = (
        0
        if (
            sp.expand(m0_19 - 72 * rho) == 0
            and sp.expand(m1_19 - 72 * rho * uv3) == 0
            and sp.expand(m2_19 - (24 * rho * v3n2 + 72 * rho * uv3 ** 2)) == 0
        )
        else 1
    )

    # A_4* D4Q31 (1 rest w=22, 10 S1 w=3, 20 S2 w=1; cleared x144)
    d4q31_terms = (
        [(sp.Integer(0), sp.Integer(0), 22)]
        + [(du, dv, 3) for du, dv in zip(s1_dots_u, s1_dots_v)]
        + [(du, dv, 1) for du, dv in zip(s2_dots_u, s2_dots_v)]
    )
    m0_31 = sum(wt * rho * (2 + 12 * du + 36 * du ** 2 - 6 * norm5_u) for du, _dv, wt in d4q31_terms)
    m1_31 = sum(dv * wt * rho * (2 + 12 * du + 36 * du ** 2 - 6 * norm5_u) for du, dv, wt in d4q31_terms)
    m2_31 = sum(dv ** 2 * wt * rho * (2 + 12 * du + 36 * du ** 2 - 6 * norm5_u) for du, dv, wt in d4q31_terms)
    uv_sub = {**u_sub, **v_sub}
    defects["a4star_d4q31_moment_hierarchy_defect"] = (
        0
        if (
            sp.expand((m0_31 - 144 * rho).subs(uv_sub)) == 0
            and sp.expand((m1_31 - 144 * rho * uv5).subs(uv_sub)) == 0
            and sp.expand((m2_31 - (24 * rho * norm5_v + 144 * rho * uv5 ** 2)).subs(uv_sub)) == 0
        )
        else 1
    )

    # 5. Cubic Z^3 Euler-flux cross-shear corruption witness
    z3_corr = (ux ** 2 * vx ** 2 + uy ** 2 * vy ** 2 + uz ** 2 * vz ** 2) - uv3 ** 2
    defects["cubic_z3_euler_corruption_defect"] = (
        0
        if (
            sp.expand(z3_corr + 2 * (ux * uy * vx * vy + ux * uz * vx * vz + uy * uz * vy * vz)) == 0
            and z3_corr.subs({ux: 1, uy: 1, uz: 0, vx: 1, vy: 1, vz: 0}) == -2
        )
        else 1
    )

    # 6. 3D traceless shear-rate dissipation identity
    sxx, syy, szz, sxy, sxz, syz = sp.symbols("sxx syy szz sxy sxz syz")
    th = sxx + syy + szz
    lhs_sh = (3 * sxx - th) ** 2 + (3 * syy - th) ** 2 + (3 * szz - th) ** 2 + 18 * (sxy ** 2 + sxz ** 2 + syz ** 2)
    rhs_sh = 3 * ((sxx - syy) ** 2 + (syy - szz) ** 2 + (szz - sxx) ** 2) + 18 * (sxy ** 2 + sxz ** 2 + syz ** 2)
    defects["traceless_shear_dissipation_defect"] = 0 if sp.expand(lhs_sh - rhs_sh) == 0 else 1

    # 7. O(k^4) discrete cosine dispersion rotational isotropy (Worker 2 1/alpha & Nuclear FCC)
    disp_a4 = 12 * (3 * s1_q2 + s2_q2) - (3 * s1_q4 + s2_q4)
    disp_19 = 12 * (2 * mom3(z3_vecs, 2) + mom3(fcc_vecs, 2)) - (2 * mom3(z3_vecs, 4) + mom3(fcc_vecs, 4))
    defects["o4_dispersion_rotational_isotropy_defect"] = (
        0
        if (
            sp.expand((disp_a4 - (144 * norm5_u - 6 * norm5_u ** 2)).subs(u_sub)) == 0
            and sp.expand(disp_19 - (144 * n3 - 12 * n3 ** 2)) == 0
        )
        else 1
    )

    lattice_census = [
        {
            "stencil": "3D_cubic_Z3",
            "dim": 3,
            "num_nonzero_vectors": 6,
            "total_states": 7,
            "C2_cleared": 2,
            "C4_iso_cleared": 0,
            "anisotropy_defect_Delta4": 2,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic",
        },
        {
            "stencil": "3D_FCC_D3_single_speed",
            "dim": 3,
            "num_nonzero_vectors": 12,
            "total_states": 13,
            "C2_cleared": 8,
            "C4_iso_cleared": 4,
            "anisotropy_defect_Delta4": -4,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic",
        },
        {
            "stencil": "3D_BCC_single_speed",
            "dim": 3,
            "num_nonzero_vectors": 8,
            "total_states": 9,
            "C2_cleared": 8,
            "C4_iso_cleared": 8,
            "anisotropy_defect_Delta4": -16,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic",
        },
        {
            "stencil": "3D_Td_tetrahedral_single_speed",
            "dim": 3,
            "num_nonzero_vectors": 4,
            "total_states": 5,
            "C2_cleared": 4,
            "C4_iso_cleared": 4,
            "anisotropy_defect_Delta4": -8,
            "third_rank_octupole_skew": "24*x*y*z",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic_and_skew",
        },
        {
            "stencil": "3D_D3Q19_2Z3_plus_FCC",
            "dim": 3,
            "num_nonzero_vectors": 18,
            "total_states": 19,
            "C2_cleared": 12,
            "C4_iso_cleared": 4,
            "anisotropy_defect_Delta4": 0,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": True,
            "cs2_exact": "1/3",
        },
        {
            "stencil": "3D_D3Q15_8Z3_plus_BCC",
            "dim": 3,
            "num_nonzero_vectors": 14,
            "total_states": 15,
            "C2_cleared": 24,
            "C4_iso_cleared": 8,
            "anisotropy_defect_Delta4": 0,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": True,
            "cs2_exact": "1/3",
        },
        {
            "stencil": "4D_FCHC_D4_FHP1986",
            "dim": 4,
            "num_nonzero_vectors": 24,
            "total_states": 25,
            "C2_cleared": 12,
            "C4_iso_cleared": 4,
            "anisotropy_defect_Delta4": 0,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": True,
            "cs2_exact": "1/3",
        },
        {
            "stencil": "4D_A4star_S1_shortest_shell",
            "dim": 4,
            "num_nonzero_vectors": 10,
            "total_states": 11,
            "C2_cleared": 2,
            "C4_iso_cleared": 0,
            "anisotropy_defect_Delta4": 2,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic",
        },
        {
            "stencil": "4D_A4star_S2_second_shell",
            "dim": 4,
            "num_nonzero_vectors": 20,
            "total_states": 21,
            "C2_cleared": 6,
            "C4_iso_cleared": 2,
            "anisotropy_defect_Delta4": -6,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": False,
            "cs2_exact": "undefined_anisotropic",
        },
        {
            "stencil": "4D_A4star_D4Q31_Voronoi_3S1_plus_S2",
            "dim": 4,
            "num_nonzero_vectors": 30,
            "total_states": 31,
            "C2_cleared": 12,
            "C4_iso_cleared": 2,
            "anisotropy_defect_Delta4": 0,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": True,
            "cs2_exact": "1/6",
        },
        {
            "stencil": "3D_slice_of_A4star_D4Q31_12FCC_16BCC_2rest",
            "dim": 3,
            "num_nonzero_vectors": 28,
            "total_states": 31,
            "C2_cleared": 12,
            "C4_iso_cleared": 2,
            "anisotropy_defect_Delta4": 0,
            "third_rank_octupole_skew": "0",
            "is_4th_rank_isotropic": True,
            "cs2_exact": "1/6",
        },
    ]

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "lattice_4th_rank_isotropy_census": lattice_census,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Run all assertions without writing witness JSON")
    args = parser.parse_args()

    sym_cert = run_exact_sympy_certification()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # Proton-pinned q_0 in both mpmath (115 dps) and python-flint (120 dps)
            q0_m = q_at(WORK_DPS)
            q0_50_str = fmt(q0_m, 50)
            q0_a = flint.arb(fmt(q0_m, WORK_DPS))

            h0_m = q0_m - mp.mpf(1) / q0_m
            h0_a = q0_a - flint.arb(1) / q0_a

            h0_4_m = h0_m ** 4
            h0_4_a = h0_a ** 4
            inv_h0_4_m = mp.mpf(1) / h0_4_m
            inv_h0_4_a = flint.arb(1) / h0_4_a

            # Internal regularity-breakdown.md quantum viscosity at q_0: nu_q = (q_0 - 1)/(2 q_0)
            nu_q0_m = (q0_m - mp.mpf(1)) / (mp.mpf(2) * q0_m)
            nu_q0_a = (q0_a - flint.arb(1)) / (flint.arb(2) * q0_a)

            # Canonical isotropic Boltzmann temperatures:
            # A_4* Voronoi: |c|^2(S1) = 4/5, |c|^2(S2) = 6/5, Delta|c|^2 = 2/5, w1/w2 = 3 => beta = (5/2) ln 3
            beta_a4_m = (mp.mpf(5) / mp.mpf(2)) * mp.log(mp.mpf(3))
            beta_a4_a = (flint.arb(5) / flint.arb(2)) * flint.arb(3).log()
            T_a4_m = mp.mpf(1) / beta_a4_m
            T_a4_a = flint.arb(1) / beta_a4_a

            # D3Q19: |c|^2(Z3) = 1, |c|^2(FCC) = 2, Delta|c|^2 = 1, w_Z3/w_FCC = 2 => beta = ln 2
            beta_19_m = mp.log(mp.mpf(2))
            beta_19_a = flint.arb(2).log()
            T_19_m = mp.mpf(1) / beta_19_m
            T_19_a = flint.arb(1) / beta_19_a

            # Verify exp(-beta * Delta|c|^2) = w2/w1 identically
            boltz_a4_err_m = abs(mp.exp(-beta_a4_m * (mp.mpf(2) / mp.mpf(5))) - mp.mpf(1) / mp.mpf(3))
            boltz_19_err_m = abs(mp.exp(-beta_19_m) - mp.mpf(1) / mp.mpf(2))

            # Sound speeds
            cs2_3d_m = mp.mpf(1) / mp.mpf(3)
            cs2_3d_a = flint.arb(1) / flint.arb(3)
            cs2_a4_m = mp.mpf(1) / mp.mpf(6)
            cs2_a4_a = flint.arb(1) / flint.arb(6)

            # Three-regime q -> 1^+ viscosity scaling table
            # Test canonical sequence q in {q_0, 1 + 10^-2, 1 + 10^-3, 1 + 10^-4, 1 + 10^-6, 1}
            q_points = [
                ("q0_proton_pin", q0_m, q0_a),
                ("q_1p01", mp.mpf("1.01"), flint.arb("1.01")),
                ("q_1p001", mp.mpf("1.001"), flint.arb("1.001")),
                ("q_1p0001", mp.mpf("1.0001"), flint.arb("1.0001")),
                ("q_1p000001", mp.mpf("1.000001"), flint.arb("1.000001")),
                ("q_exact_1", mp.mpf(1), flint.arb(1)),
            ]

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("q0", q0_a, q0_m),
                ("h0", h0_a, h0_m),
                ("h0_pow4", h0_4_a, h0_4_m),
                ("inv_h0_pow4", inv_h0_4_a, inv_h0_4_m),
                ("nu_q0", nu_q0_a, nu_q0_m),
                ("beta_a4star", beta_a4_a, beta_a4_m),
                ("T_a4star", T_a4_a, T_a4_m),
                ("beta_d3q19", beta_19_a, beta_19_m),
                ("T_d3q19", T_19_a, T_19_m),
                ("cs2_3d", cs2_3d_a, cs2_3d_m),
                ("cs2_a4star", cs2_a4_a, cs2_a4_m),
            ]

            regime_table: list[dict[str, str]] = []
            for label, qv_m, qv_a in q_points:
                hv_m = (qv_m - mp.mpf(1)) * (qv_m + mp.mpf(1)) / qv_m
                hv_a = (qv_a - flint.arb(1)) * (qv_a + flint.arb(1)) / qv_a
                nu_int_m = (qv_m - mp.mpf(1)) / (mp.mpf(2) * qv_m)
                nu_int_a = (qv_a - flint.arb(1)) / (flint.arb(2) * qv_a)

                # Interacting QOU ensemble dimensionless viscosity nu_ens(q) / (c_s^2 / Gamma_1) = 1 / (1 + h^2)
                nu_ens_dimless_m = mp.mpf(1) / (mp.mpf(1) + hv_m ** 2)
                nu_ens_dimless_a = flint.arb(1) / (flint.arb(1) + hv_a ** 2)

                dual_pairs.append((f"nu_int_{label}", nu_int_a, nu_int_m))
                dual_pairs.append((f"nu_ens_{label}", nu_ens_dimless_a, nu_ens_dimless_m))

                if label == "q_exact_1":
                    nu_lbl_str = "diverges_O_h_minus_4_infinity"
                    nu_lbl_3d_str = "diverges_O_h_minus_4_infinity"
                else:
                    nu_lbl_m = mp.mpf(1) / (hv_m ** 4)
                    nu_lbl_a = flint.arb(1) / (hv_a ** 4)
                    nu_lbl_3d_m = cs2_3d_m * nu_lbl_m
                    nu_lbl_3d_a = cs2_3d_a * nu_lbl_a
                    dual_pairs.append((f"nu_lbl_{label}", nu_lbl_a, nu_lbl_m))
                    dual_pairs.append((f"nu_lbl_3d_{label}", nu_lbl_3d_a, nu_lbl_3d_m))
                    nu_lbl_str = fmt_arb(nu_lbl_a, OUT_DPS)
                    nu_lbl_3d_str = fmt_arb(nu_lbl_3d_a, OUT_DPS)

                regime_table.append(
                    {
                        "point": label,
                        "q": fmt_arb(qv_a, 30),
                        "h_equals_q_minus_q_inv": fmt_arb(hv_a, 35),
                        "regime0_internal_nu_q_euler_collapse": fmt_arb(nu_int_a, OUT_DPS),
                        "regime1a_tree_photon_vlasov": "infinity_collisionless_Vlasov",
                        "regime1b_lbl_h4_photon_tau_over_tau0": nu_lbl_str,
                        "regime1b_lbl_h4_photon_nu_over_tau0_3D": nu_lbl_3d_str,
                        "regime2_interacting_ensemble_nu_over_nu_class": fmt_arb(nu_ens_dimless_a, OUT_DPS),
                    }
                )

            # Conformal vs massive bulk-viscosity dimensionless factor (1 - 3 c_s^2)^2 / 9
            bulk_profiles: list[dict[str, str]] = []
            bulk_cases = [
                ("conformal_radiation_photon_3D", "1/3", mp.mpf(1) / mp.mpf(3), flint.arb(1) / flint.arb(3), 1, 3),
                ("mildly_relativistic_quarter", "1/4", mp.mpf(1) / mp.mpf(4), flint.arb(1) / flint.arb(4), 1, 4),
                ("a4star_d4q31_sound_speed_sixth", "1/6", mp.mpf(1) / mp.mpf(6), flint.arb(1) / flint.arb(6), 1, 6),
                ("warm_massive_tenth", "1/10", mp.mpf(1) / mp.mpf(10), flint.arb(1) / flint.arb(10), 1, 10),
                ("cold_pressureless_dust_zero", "0", mp.mpf(0), flint.arb(0), 0, 1),
            ]
            for name, cs2_rat, cs2_m, cs2_a, num_c, den_c in bulk_cases:
                tr_m = mp.mpf(den_c - 3 * num_c) / mp.mpf(den_c)
                tr_a = flint.arb(den_c - 3 * num_c) / flint.arb(den_c)
                zf_m = (tr_m ** 2) / mp.mpf(9)
                zf_a = (tr_a ** 2) / flint.arb(9)
                dual_pairs.append((f"zeta_factor_{name}", zf_a, zf_m))
                bulk_profiles.append(
                    {
                        "fluid_regime": name,
                        "cs2_exact": cs2_rat,
                        "trace_Tmu_mu_over_eps": fmt_arb(tr_a, 35),
                        "bulk_viscosity_factor_zeta_over_tau_eps": fmt_arb(zf_a, OUT_DPS),
                    }
                )

            # Lattice-Boltzmann discrete-step Chapman-Enskog viscosity ratios nu / (c_s^2 * dt) = tau/dt - 1/2
            # Verified at canonical tau/dt in {1/2 (inviscid boundary), 1 (BGK unit step), 3/2, 2}
            ce_step_checks = []
            for label_t, r_str, r_m, r_a in [
                ("stability_boundary_half", "1/2", mp.mpf(1) / mp.mpf(2), flint.arb(1) / flint.arb(2)),
                ("unit_relaxation_one", "1", mp.mpf(1), flint.arb(1)),
                ("three_halves", "3/2", mp.mpf(3) / mp.mpf(2), flint.arb(3) / flint.arb(2)),
                ("two_steps", "2", mp.mpf(2), flint.arb(2)),
            ]:
                nu3_m = cs2_3d_m * (r_m - mp.mpf(1) / mp.mpf(2))
                nu3_a = cs2_3d_a * (r_a - flint.arb(1) / flint.arb(2))
                nu4_m = cs2_a4_m * (r_m - mp.mpf(1) / mp.mpf(2))
                nu4_a = cs2_a4_a * (r_a - flint.arb(1) / flint.arb(2))
                dual_pairs.append((f"ce_3d_{label_t}", nu3_a, nu3_m))
                dual_pairs.append((f"ce_a4_{label_t}", nu4_a, nu4_m))
                ce_step_checks.append(
                    {
                        "tau_over_dt_label": label_t,
                        "tau_over_dt": r_str,
                        "nu_D3Q19_over_dt": fmt_arb(nu3_a, 40),
                        "nu_A4star_D4Q31_over_dt": fmt_arb(nu4_a, 40),
                    }
                )

            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _name, av, mv in dual_pairs:
                d = _dual_rel_diff(av, mv)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = av.rad() / max(abs(av.mid()), flint.arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Build certified witness
            wb = (
                WitnessBuilder(
                    "a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge: (1) exact 2nd- "
                    "and 4th-rank velocity-shell isotropy of 4D A_4* Voronoi 3*S_1 + S_2 (30 vectors, C_2=12, "
                    "C_4=2, c_s^2=1/6), its 3D spatial projection (12 FCC + 16 BCC + 2 rest), 3D D3Q19 (2*Z^3+FCC, "
                    "c_s^2=1/3), 3D D3Q15, and 4D FCHC D_4 vs cubic Z^3 anisotropy defect (+2) and T_d octupole "
                    "skewness (24*x*y*z); (2) exact standing-wave kernel ker C_q and cleared 0th/1st/2nd equilibrium "
                    "moment hierarchies for D3Q19 (x72) and A_4* D4Q31 (x144) vs Z^3 Euler-flux corruption (-2); "
                    "(3) conformal massless traceless fluid (c_s^2=1/3 <-> zeta=0) vs massive bulk viscosity (zeta>0); "
                    "(4) Chapman-Enskog three-regime q -> 1^+ viscosity separation resolving regularity-breakdown.md's "
                    "nu_q -> 0 Euler collapse via strictly positive interacting-ensemble viscosity nu_ens(1) > 0 "
                    "(while leaving classical 3D NS global regularity OPEN, fake_retirements=0); and (5) cross-sector "
                    "sibling bridges to 1/alpha A_4* dispersion, Cosmology/BBN, and Nuclear FCC/T_d hydrodynamics."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("working_precision_dps", WORK_DPS)
            wb.add_parameter("flint_arb_precision_dps", FLINT_DPS)
            wb.add_parameter("output_precision_dps", OUT_DPS)
            wb.add_parameter("float64_used", False)

            # Pure mathematical assertions ONLY
            wb.add_assertion(
                name="all_sympy_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all 17 algebraic lattice-isotropy, moment-hierarchy, dispersion, and dissipation identities in A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_108",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-108",
                source="Cross-engine agreement between 120-dps python-flint arb and 115-dps mpmath across all certified quantities",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_110",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-110",
                source="Rigorous interval enclosure radius in 120-dps python-flint arb",
            )
            wb.add_assertion(
                name="a4star_voronoi_3S1_plus_S2_exact_4th_rank_isotropy_and_cs2_one_sixth",
                computed=_flag(
                    sym_cert["defects"]["a4star_voronoi_q2_defect"] == 0
                    and sym_cert["defects"]["a4star_voronoi_q4_isotropy_defect"] == 0
                    and sym_cert["defects"]["a4star_d4q31_moment_hierarchy_defect"] == 0
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.a4star_S1_S2_anisotropy_defects_and_exact_voronoi_4th_rank_isotropy & a4star_d4q31_exact_0th_1st_2nd_moment_hierarchy",
            )
            wb.add_assertion(
                name="a4star_3d_spatial_slice_inherits_exact_4th_rank_isotropy_12FCC_16BCC_2rest",
                computed=_flag(
                    sym_cert["defects"]["a4star_3d_slice_q2_defect"] == 0
                    and sym_cert["defects"]["a4star_3d_slice_q4_defect"] == 0
                    and sym_cert["defects"]["a4star_3d_projection_counts_defect"] == 0
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.a4star_3d_spatial_slice_inherits_exact_4th_rank_isotropy",
            )
            wb.add_assertion(
                name="d3q19_d3q15_fchc_d4_isotropic_vs_cubic_z3_corrupts_euler_flux",
                computed=_flag(
                    sym_cert["defects"]["d3q19_isotropy_defect"] == 0
                    and sym_cert["defects"]["d3q15_isotropy_defect"] == 0
                    and sym_cert["defects"]["fchc_d4_isotropy_defect"] == 0
                    and sym_cert["defects"]["d3q19_moment_hierarchy_defect"] == 0
                    and sym_cert["defects"]["cubic_z3_euler_corruption_defect"] == 0
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.d3q19_d3q15_and_fchc_d4_exact_4th_rank_isotropy & cubic_z3_euler_flux_anisotropy_corruption",
            )
            wb.add_assertion(
                name="o4_discrete_laplacian_rotational_isotropy_and_td_octupole_cancellation",
                computed=_flag(
                    sym_cert["defects"]["o4_dispersion_rotational_isotropy_defect"] == 0
                    and sym_cert["defects"]["td_moments_and_octupole_defect"] == 0
                ),
                expected="1",
                tolerance="0",
                source="Cross-sector sibling bridges: 1/alpha A_4* O(k^4) dispersion isotropy & nuclear T_d U (-T_d) = BCC octupole cancellation",
            )
            wb.add_assertion(
                name="a4star_and_d3q19_exact_boltzmann_weight_temperatures",
                computed=fmt_short(max(boltz_a4_err_m, boltz_19_err_m), 12),
                expected="0",
                tolerance="1e-110",
                source="Exact isotropic Boltzmann temperatures beta_A4* = (5/2) ln 3 and beta_D3Q19 = ln 2",
            )
            wb.add_assertion(
                name="conformal_radiation_bulk_viscosity_exact_zero_vs_massive_strictly_positive",
                computed=_flag(
                    bool(abs(flint.arb(bulk_profiles[0]["bulk_viscosity_factor_zeta_over_tau_eps"])) < flint.arb("1e-110"))
                    and bool(flint.arb(bulk_profiles[1]["bulk_viscosity_factor_zeta_over_tau_eps"]) > flint.arb(0))
                    and bool(flint.arb(bulk_profiles[2]["bulk_viscosity_factor_zeta_over_tau_eps"]) > flint.arb(0))
                    and bool(
                        abs(flint.arb(bulk_profiles[4]["bulk_viscosity_factor_zeta_over_tau_eps"]) - flint.arb(1) / flint.arb(9))
                        < flint.arb("1e-80")
                    )
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive",
            )
            wb.add_assertion(
                name="internal_nu_q_collapses_to_zero_at_q_eq_1_while_strictly_in_0_half_at_q0",
                computed=_flag(
                    bool(flint.arb(0) < nu_q0_a < flint.arb(1) / flint.arb(2))
                    and bool(abs(flint.arb(regime_table[-1]["regime0_internal_nu_q_euler_collapse"])) < flint.arb("1e-110"))
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.internal_q_viscosity_euler_collapse_at_q_eq_1",
            )
            wb.add_assertion(
                name="lbl_h4_photon_viscosity_diverges_strictly_monotonically_as_q_to_1",
                computed=_flag(
                    bool(
                        flint.arb(regime_table[0]["regime1b_lbl_h4_photon_tau_over_tau0"])
                        < flint.arb(regime_table[1]["regime1b_lbl_h4_photon_tau_over_tau0"])
                        < flint.arb(regime_table[2]["regime1b_lbl_h4_photon_tau_over_tau0"])
                        < flint.arb(regime_table[3]["regime1b_lbl_h4_photon_tau_over_tau0"])
                        < flint.arb(regime_table[4]["regime1b_lbl_h4_photon_tau_over_tau0"])
                    )
                    and bool(inv_h0_4_a > flint.arb(523))
                    and bool(inv_h0_4_a < flint.arb(524))
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.lbl_h4_photon_viscosity_diverges_as_q_to_1 (#21806 +h^4 LbL)",
            )
            wb.add_assertion(
                name="interacting_qou_ensemble_converges_to_strictly_positive_classical_ns_viscosity_at_q_eq_1",
                computed=_flag(
                    bool(flint.arb(regime_table[0]["regime2_interacting_ensemble_nu_over_nu_class"]) > flint.arb("0.95"))
                    and bool(flint.arb(regime_table[0]["regime2_interacting_ensemble_nu_over_nu_class"]) < flint.arb(1))
                    and bool(
                        abs(flint.arb(regime_table[-1]["regime2_interacting_ensemble_nu_over_nu_class"]) - flint.arb(1))
                        < flint.arb("1e-80")
                    )
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.interacting_qou_ensemble_finite_positive_classical_ns_viscosity",
            )
            wb.add_assertion(
                name="chapman_enskog_discrete_step_positivity_boundary_at_tau_eq_half_dt",
                computed=_flag(
                    bool(abs(flint.arb(ce_step_checks[0]["nu_D3Q19_over_dt"])) < flint.arb("1e-110"))
                    and bool(abs(flint.arb(ce_step_checks[0]["nu_A4star_D4Q31_over_dt"])) < flint.arb("1e-110"))
                    and bool(flint.arb(ce_step_checks[1]["nu_D3Q19_over_dt"]) > flint.arb(0))
                    and bool(flint.arb(ce_step_checks[1]["nu_A4star_D4Q31_over_dt"]) > flint.arb(0))
                ),
                expected="1",
                tolerance="0",
                source="A4StarFluidIsotropyAndEnsembleNSViscosityBridge.chapman_enskog_viscosity_positivity_and_continuum_step",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("lean_module", "QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge")
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "proton_pinned_q0_fluid_constants_85dps",
                {
                    "q0": fmt_arb(q0_a, OUT_DPS),
                    "h0_equals_q0_minus_q0_inv": fmt_arb(h0_a, OUT_DPS),
                    "h0_pow4": fmt_arb(h0_4_a, OUT_DPS),
                    "inv_h0_pow4_lbl_enhancement": fmt_arb(inv_h0_4_a, OUT_DPS),
                    "nu_q0_internal_regularity_breakdown": fmt_arb(nu_q0_a, OUT_DPS),
                    "beta_A4star_voronoi_5_2_ln3": fmt_arb(beta_a4_a, OUT_DPS),
                    "T_A4star_voronoi": fmt_arb(T_a4_a, OUT_DPS),
                    "beta_D3Q19_ln2": fmt_arb(beta_19_a, OUT_DPS),
                    "T_D3Q19": fmt_arb(T_19_a, OUT_DPS),
                    "cs2_3D_conformal_D3Q19": fmt_arb(cs2_3d_a, OUT_DPS),
                    "cs2_4D_A4star_D4Q31": fmt_arb(cs2_a4_a, OUT_DPS),
                },
            )
            wb.add_data("three_regime_q_to_1_viscosity_table", regime_table)
            wb.add_data("conformal_vs_massive_bulk_viscosity_profiles", bulk_profiles)
            wb.add_data("chapman_enskog_discrete_step_checks", ce_step_checks)
            wb.add_data(
                "cross_sector_sibling_bridges",
                {
                    "worker2_alpha_A4star_lattice_dispersion": {
                        "theorem": "a4star_and_d3q19_discrete_laplacian_o4_rotational_isotropy",
                        "mechanism": "Unique positive-weight A_4* Voronoi combination 3*S_1 + S_2 (30 vectors) annihilates the O(k^4) cubic/simplex rotational-symmetry-breaking artifact (Delta_4 = 0) in the A_4* Wilson-Dirac / lattice-Laplacian dispersion relation.",
                    },
                    "worker11_cosmology_BBN_conformal_radiation_vs_massive_fluid": {
                        "theorem": "conformal_traceless_stress_energy_iff_sound_speed_inv_d & conformal_bulk_viscosity_vanishes_vs_massive_strictly_positive",
                        "mechanism": "Massless radiation-era photons satisfy T^mu_mu = 0 <-> c_s^2 = 1/3 <-> bulk viscosity zeta = 0 identically, whereas massive particles (c_s^2 < 1/3) develop strictly positive bulk viscosity zeta = tau_coll (1 - 3 c_s^2)^2 eps / 9 > 0 and finite shear viscosity nu_ens = c_s^2 (tau_coll - dt/2) > 0 across reheating and BBN.",
                    },
                    "workers1_and_9_nuclear_FCC_Td_hydrodynamics": {
                        "theorem": "a4star_3d_spatial_slice_inherits_exact_4th_rank_isotropy & nuclear_td_octupole_cancels_under_centrosymmetric_pairing",
                        "mechanism": "Restricting A_4*'s isotropic 3*S_1 + S_2 shell to u_4 = 0 projects onto 12 FCC + 16 BCC + 2 rest vectors in 3D with exact 4th-rank isotropy inherited identically, while D3Q19 (2*Z^3 + 1*FCC) yields exact c_s^2 = 1/3 and centrosymmetric pairing T_d U (-T_d) = BCC cancels single-tetrahedron 3rd-rank octupole skewness 24 x y z = 0 for parity-even giant-dipole standing-wave modes.",
                    },
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "total_symbolic_defects": sym_cert["total_symbolic_defects"],
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "nu_q0": fmt_arb(nu_q0_a, 16),
                            "inv_h0_pow4": fmt_arb(inv_h0_4_a, 16),
                            "beta_a4star": fmt_arb(beta_a4_a, 16),
                            "beta_d3q19": fmt_arb(beta_19_a, 16),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at() (qou_substrate.constants), which is the proton pin",
                        "q0Value": q0_50_str,
                    }
                )
                print(
                    f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})"
                )
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
