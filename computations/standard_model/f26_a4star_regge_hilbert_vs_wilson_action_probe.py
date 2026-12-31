#!/usr/bin/env python3
# polynomial_q_not_applicable: exact 4D A_4* Delaunay-Voronoi permutohedron Pi_4 combinatorics, Regge-Einstein-Hilbert vs Christ-Friedberg-Lee Wilson plaquette isotropy, and 115/85-dps dual FLINT+mpmath non-fitted Stage-2 F26 UV prefactor census at proton-anchored q_0.
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe:
F26 Stage-2 Geometric Attack — Exact A_4* Simplicial Regge-Einstein-Hilbert Hinge Action
vs. Christ-Friedberg-Lee Wilson Gauge-Plaquette Action (Zero-Fit Geometric Prefactor Census
for M_Pl_bar / M_GUT).

Companion Stage-T2 Lean v4.35.0 module (pure [CommRing R] / [IsStrictOrderedRing R],
0 placeholders, 0 custom axioms, field-free, 0 R/C/Q, 0 Matrix, 0 Classical, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F26A4StarReggeHilbertVsWilsonActionBridge.lean

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` ONLY),
    FLINT_PREC_BITS = 384 (~115 dps, serialized via `flint.arb.str(OUT_DPS, radius=False)`),
    serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 384-bit) vs `mpmath` (115 dps) cross-certification
    of all numerical observables (`max rel diff < 1e-100`).
  - Exact SymPy 4D geometric enumeration of all 120 vertices, 30 facets, and 150 2-faces of the
    4D permutohedron Pi_4, proving exact ratio = 1 continuum isotropy for BOTH the CFL Wilson
    action on arbitrary antisymmetric F_{mu nu} AND the constant-curvature Regge-Hilbert action,
    plus exact algebraic verification of every Stage-T2 Lean identity (`0` defects).
  - ZERO fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`), zero raw JSON floats, zero float64 literals, zero quadrature.
  - Brutal Honesty: Tree-level A_4* Regge-Wilson equipartition obeys the strict square-root
    ceiling M_Pl_bar / M_GUT ~ sqrt(alpha_GUT^-1) in [0.48, 15.0], failing by 1.3-2.8 dex on
    M_Pl (387x to 3.8e5x on G_N), while q-deformed / linear-in-(1/S_{cell,4}) dressings straddle
    R_bar_UV in [68.5, 500.5] without a first-principles derivation or unique selection.
    F26 remains strictly OPEN (`fake_retirements = 0`).
"""

from __future__ import annotations

import itertools
import json
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384

# Strictly isolated experimental comparison boundary (NEVER enters derivations or fits).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022 gravitational and SI2019 conversion constants isolated strictly "
        "for post-derivation comparison against QOU #21778 unification scales."
    ),
    "datasets": {
        "codata_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "newton_G_m3_kg_s2": "6.67430e-11",
            "newton_G_unc_m3_kg_s2": "0.00015e-11",
            "si2019_h_J_s": "6.62607015e-34",
            "si2019_c_m_s": "299792458",
            "si2019_e_C": "1.602176634e-19",
            "m_p_GeV": "0.93827208943",
        },
    },
}


def _arb_str(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Exact radius-free FLINT arb decimal serialization."""
    return val.mid().str(digits, radius=False)


def _arb_from_mpf(val: mp.mpf) -> flint.arb:
    """Exact high-precision string handoff from mpmath to 384-bit FLINT arb."""
    return flint.arb(mp.nstr(val, WORK_DPS))


def _rel_diff_arb_mp(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    """Relative discrepancy |flint.arb.mid - mpmath| / max(|mpmath|, 1)."""
    a_mid = mp.mpf(_arb_str(a_val, WORK_DPS))
    denom = abs(m_val) if abs(m_val) > mp.mpf(1) else mp.mpf(1)
    return abs(a_mid - m_val) / denom


def verify_a4star_geometry_and_stage_t2_sympy() -> dict[str, Any]:
    """Exact SymPy enumeration of the 4D A_4* Delaunay-Voronoi permutohedron Pi_4,
    proof of exact ratio = 1 continuum isotropy for both CFL Wilson and Regge-Hilbert
    actions, and exact algebraic certification of all Stage-T2 Lean identities."""
    defects: dict[str, str] = {}
    checked = 0

    def check(name: str, expr: sp.Expr) -> None:
        nonlocal checked
        checked += 1
        s = sp.simplify(sp.expand(expr))
        if s != 0:
            defects[name] = str(s)

    # 1. Exact 5D -> 4D orthonormal basis Q for R^5_0 = {x in R^5 : sum x_i = 0}
    b_raw = sp.Matrix(
        [
            [1, -1, 0, 0, 0],
            [1, 1, -2, 0, 0],
            [1, 1, 1, -3, 0],
            [1, 1, 1, 1, -4],
        ]
    ).T
    cols = [b_raw[:, j] / sp.sqrt(b_raw[:, j].dot(b_raw[:, j])) for j in range(4)]
    q_mat = sp.Matrix.hstack(*cols)
    check("orthonormal_basis_Q", sum((q_mat.T * q_mat - sp.eye(4))[i, j] ** 2 for i in range(4) for j in range(4)))

    # 2. Fundamental A_4* Schlafli 4-simplex (0, w_1, w_2, w_3, w_4)
    def w_vec(k: int) -> sp.Matrix:
        return sp.Matrix([sp.Rational(k, 5)] * (5 - k) + [sp.Rational(k - 5, 5)] * k)

    verts = [w_vec(k) for k in range(5)]
    e_mat = sp.Matrix.hstack(*[verts[k] - verts[0] for k in range(1, 5)])
    g4 = e_mat.T * e_mat
    vol_simplex = sp.sqrt(g4.det()) / sp.factorial(4)
    v_cell = sp.Integer(1) / sp.sqrt(5)
    check("a4star_24_simplices_fill_cell", 24 * vol_simplex - v_cell)

    # 3. Exact Voronoi permutohedron Pi_4 (120 vertices, 30 facets, 150 2-faces)
    pi4_verts = [
        sp.Matrix([sp.Rational(x, 5) for x in p])
        for p in itertools.permutations([-2, -1, 0, 1, 2])
    ]
    s1_set: set[tuple[sp.Rational, ...]] = set()
    for sgn in (1, -1):
        for pos in range(5):
            v = [-sgn] * 5
            v[pos] = 4 * sgn
            s1_set.add(tuple(sp.Rational(x, 5) for x in v))
    s2_set: set[tuple[sp.Rational, ...]] = set()
    for sgn in (1, -1):
        for pair in itertools.combinations(range(5), 2):
            v = [-2 * sgn] * 5
            for p_idx in pair:
                v[p_idx] = 3 * sgn
            s2_set.add(tuple(sp.Rational(x, 5) for x in v))
    facets = sorted(s1_set | s2_set)
    f_mats = [sp.Matrix(f) for f in facets]
    f_rhs = [m.dot(m) / 2 for m in f_mats]
    facet_verts = [
        {idx for idx, pv in enumerate(pi4_verts) if m.dot(pv) == rhs}
        for m, rhs in zip(f_mats, f_rhs)
    ]

    check("pi4_f0_120", sp.Integer(len(pi4_verts) - 120))
    check("pi4_f3_30", sp.Integer(len(facets) - 30))

    # Enumerate all 150 2-faces of Pi_4 & verify exact CFL Wilson 4D bivector isotropy!
    f_syms = sp.symbols("F01 F02 F03 F12 F13 F23")
    f_tens = sp.zeros(4, 4)
    for sym, (ia, ib) in zip(f_syms, [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]):
        f_tens[ia, ib] = sym
        f_tens[ib, ia] = -sym

    n_hex_faces = 0
    n_sq_faces = 0
    sum_adel = sp.Integer(0)
    sum_avor = sp.Integer(0)
    sum_wcfl = sp.Integer(0)
    sum_prod = sp.Integer(0)
    s_ym_quad = sp.Integer(0)

    for i, j in itertools.combinations(range(len(facets)), 2):
        inter = facet_verts[i] & facet_verts[j]
        if len(inter) >= 4:
            fi, fj = f_mats[i], f_mats[j]
            u4 = q_mat.T * fi
            v4 = q_mat.T * fj
            g_del = sp.Matrix([[fi.dot(fi), fi.dot(fj)], [fj.dot(fi), fj.dot(fj)]])
            a_del = sp.sqrt(g_del.det()) / 2
            if len(inter) == 6:
                n_hex_faces += 1
                a_vor = sp.Rational(3, 2) * sp.sqrt(3) * sp.Rational(2, 25)
            else:
                n_sq_faces += 1
                a_vor = sp.Rational(2, 25)
            sum_adel += a_del
            sum_avor += a_vor
            sum_wcfl += a_vor / a_del
            sum_prod += a_del * a_vor
            flux = (u4.T * f_tens * v4)[0] / 2
            s_ym_quad += (a_vor / a_del) * (flux**2) / 2

    check("pi4_hex_faces_60", sp.Integer(n_hex_faces - 60))
    check("pi4_sq_faces_90", sp.Integer(n_sq_faces - 90))
    check("pi4_f2_150", sp.Integer(n_hex_faces + n_sq_faces - 150))

    # Divide by 3 (each 2-face of Pi_4 is shared by 3 Voronoi cells)
    sum_adel_cell = sp.simplify(sum_adel / 3)
    sum_avor_cell = sp.simplify(sum_avor / 3)
    sum_wcfl_cell = sp.simplify(sum_wcfl / 3)
    sum_prod_cell = sp.simplify(sum_prod / 3)
    s_ym_cell = sp.simplify(sp.expand(s_ym_quad / 3))
    f_sq = sum(s**2 for s in f_syms)

    check("a4star_sum_Adel_exact", sum_adel_cell - (2 * sp.sqrt(15) + 6 * sp.sqrt(5)))
    check("a4star_sum_Avor_exact", sum_avor_cell - sp.Rational(12, 5) * (1 + sp.sqrt(3)))
    check("a4star_W_CFL_exact", sum_wcfl_cell - sp.Rational(36, 5) * sp.sqrt(5))
    check("a4star_bivector_vol_sum_6Vcell", sum_prod_cell - 6 * v_cell)
    check("a4star_cfl_wilson_exact_isotropy_ratio_1", s_ym_cell - v_cell * f_sq / 2)
    check(
        "a4star_sqrt5_free_regge_wilson_ratio",
        sum_wcfl_cell / sum_adel_cell - sp.Rational(3, 5) * (3 - sp.sqrt(3)),
    )

    # 4. Stage-T2 Lean polynomial/ring identities
    a_s, k_s, mpb_s, pi_s, tr_s, sig_s, wc_s, ug_s, lam_s, q_s = sp.symbols(
        "a_s k_s mpb_s pi_s tr_s sig_s wc_s ug_s lam_s q_s"
    )
    a_i = sp.sqrt(15) * a_s**2 / 10
    a_ii = sp.sqrt(5) * a_s**2 / 5
    a_is = 3 * sp.sqrt(3) * a_s**2 / 25
    a_iis = 2 * a_s**2 / 25
    w_i = a_is / a_i
    w_ii = a_iis / a_ii
    check("hodge_star_ratio_3_to_1", w_i - 3 * w_ii)
    check(
        "regge_const_curvature_exact_ratio_1",
        2 * mpb_s**2 * (20 * a_i * (k_s * a_is) + 30 * a_ii * (k_s * a_iis))
        - mpb_s**2 * (12 * k_s) * (a_s**4 / sp.sqrt(5)),
    )
    # Equipartition lock
    mpb_sq_eq = wc_s * ug_s * lam_s**2 / (4 * pi_s * tr_s * sig_s)
    check(
        "regge_wilson_equipartition_MPl_bar",
        4 * pi_s * tr_s * sig_s * mpb_sq_eq - wc_s * ug_s * lam_s**2,
    )
    check(
        "regge_wilson_equipartition_MPl",
        tr_s * sig_s * (8 * pi_s * mpb_sq_eq) - 2 * wc_s * ug_s * lam_s**2,
    )
    # q-deformed ladder identities
    hb2_q = (q_s - 1) ** 2 / q_s**2
    s4_q = (q_s - 1) ** 2 / q_s**3
    check("q_inv_S4_eq_q_inv_hb2", 1 / s4_q - q_s / hb2_q)
    check(
        "q3_minus_q2_pos_decomp",
        (q_s**2 + 1 + 1 / q_s**2) - (q_s + 1 / q_s) - ((q_s - 1) ** 2 + 1 / q_s**2 + (q_s - 1 / q_s)),
    )
    check("euler_T4_delaunay", sp.Integer(1 - 15 + 50 - 60 + 24))
    check("euler_S3_permutohedron", sp.Integer(120 - 240 + 150 - 30))
    check("dehn_sommerville_4d", sp.Integer(2 * 60 - 5 * 24))

    return {
        "identities_checked": checked,
        "defect_count": len(defects),
        "defects": defects,
        "pi4_f_vector": [120, 240, 150, 30],
        "delaunay_f_vector_per_cell": [1, 15, 50, 60, 24],
        "cfl_wilson_continuum_isotropy_ratio": "1",
        "regge_const_curvature_continuum_ratio": "1",
    }


def run_probe() -> dict[str, Any]:
    flint.ctx.prec = FLINT_PREC_BITS
    sympy_res = verify_a4star_geometry_and_stage_t2_sympy()

    # Load QOU's own certified #21778 SO(10) unification witness
    w_so10_raw = json.loads(
        (_ROOT / "computations/standard_model/so10-heavy-threshold-and-weinberg-alphas-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w_so10 = w_so10_raw.get("data", w_so10_raw)["so10_threshold_and_proton_decay_benchmarks"]

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        qi0 = mp.mpf(1) / q0
        q2 = q0 + qi0
        q3 = q0**2 + mp.mpf(1) + qi0**2
        hbar_q0 = (q0 - mp.mpf(1)) * qi0
        hbar_q0_sq = hbar_q0**2
        S_cell4 = (q0 - mp.mpf(1)) ** 2 * qi0**3
        Q_bulk0 = (q0 - mp.mpf(1)) ** 2 * qi0
        sqrt_8pi = mp.sqrt(mp.mpf(8) * mp.pi)

        q0_a = _arb_from_mpf(q0)
        qi0_a = flint.arb(1) / q0_a
        q2_a = q0_a + qi0_a
        q3_a = q0_a**2 + flint.arb(1) + qi0_a**2
        hbar_q0_sq_a = ((q0_a - flint.arb(1)) * qi0_a) ** 2
        S_cell4_a = (q0_a - flint.arb(1)) ** 2 * qi0_a**3
        Q_bulk0_a = (q0_a - flint.arb(1)) ** 2 * qi0_a
        pi_a = flint.arb.pi()
        sqrt_8pi_a = (flint.arb(8) * pi_a).sqrt()

        max_flint_mp_diff = mp.mpf(0)

        def track(a_v: flint.arb, m_v: mp.mpf) -> None:
            nonlocal max_flint_mp_diff
            rd = _rel_diff_arb_mp(a_v, m_v)
            if rd > max_flint_mp_diff:
                max_flint_mp_diff = rd

        # Exact 4D A_4* dimensionless geometric invariants (unit a = 1)
        s5 = mp.sqrt(mp.mpf(5))
        s3 = mp.sqrt(mp.mpf(3))
        s5_a = flint.arb(5).sqrt()
        s3_a = flint.arb(3).sqrt()

        V_cell = mp.mpf(1) / s5
        V_cell_a = flint.arb(1) / s5_a
        V_simplex = V_cell / mp.mpf(24)
        V_simplex_a = V_cell_a / flint.arb(24)

        A_I = s3 * s5 / mp.mpf(10)
        A_I_a = s3_a * s5_a / flint.arb(10)
        A_II = s5 / mp.mpf(5)
        A_II_a = s5_a / flint.arb(5)
        A_I_star = mp.mpf(3) * s3 / mp.mpf(25)
        A_I_star_a = flint.arb(3) * s3_a / flint.arb(25)
        A_II_star = mp.mpf(2) / mp.mpf(25)
        A_II_star_a = flint.arb(2) / flint.arb(25)

        w_I = mp.mpf(6) * s5 / mp.mpf(25)
        w_I_a = flint.arb(6) * s5_a / flint.arb(25)
        w_II = mp.mpf(2) * s5 / mp.mpf(25)
        w_II_a = flint.arb(2) * s5_a / flint.arb(25)

        W_CFL = mp.mpf(20) * w_I + mp.mpf(30) * w_II
        W_CFL_a = flint.arb(20) * w_I_a + flint.arb(30) * w_II_a
        sum_A_h = mp.mpf(20) * A_I + mp.mpf(30) * A_II
        sum_A_h_a = flint.arb(20) * A_I_a + flint.arb(30) * A_II_a
        sum_A_star = mp.mpf(20) * A_I_star + mp.mpf(30) * A_II_star
        sum_A_star_a = flint.arb(20) * A_I_star_a + flint.arb(30) * A_II_star_a
        sum_AAstar = mp.mpf(20) * A_I * A_I_star + mp.mpf(30) * A_II * A_II_star
        sum_AAstar_a = flint.arb(20) * A_I_a * A_I_star_a + flint.arb(30) * A_II_a * A_II_star_a

        sqrt_V = mp.sqrt(V_cell)
        sqrt_V_a = V_cell_a.sqrt()
        Sigma_R = sum_A_h / sqrt_V
        Sigma_R_a = sum_A_h_a / sqrt_V_a
        Sigma_V = sum_A_star / sqrt_V
        Sigma_V_a = sum_A_star_a / sqrt_V_a
        ratio_W_sumA = W_CFL / sum_A_h
        ratio_W_sumA_a = W_CFL_a / sum_A_h_a
        ratio_W_SigmaR = W_CFL / Sigma_R
        ratio_W_SigmaR_a = W_CFL_a / Sigma_R_a

        for av, mv in (
            (V_cell_a, V_cell),
            (V_simplex_a, V_simplex),
            (A_I_a, A_I),
            (A_II_a, A_II),
            (A_I_star_a, A_I_star),
            (A_II_star_a, A_II_star),
            (w_I_a, w_I),
            (w_II_a, w_II),
            (W_CFL_a, W_CFL),
            (sum_A_h_a, sum_A_h),
            (sum_A_star_a, sum_A_star),
            (sum_AAstar_a, sum_AAstar),
            (Sigma_R_a, Sigma_R),
            (Sigma_V_a, Sigma_V),
            (ratio_W_sumA_a, ratio_W_sumA),
            (ratio_W_SigmaR_a, ratio_W_SigmaR),
        ):
            track(av, mv)

        # Comparison-only CODATA 2022 Planck & G_N targets
        cd = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022"]
        G_N_obs = mp.mpf(cd["newton_G_m3_kg_s2"])
        h_SI = mp.mpf(cd["si2019_h_J_s"])
        c_SI = mp.mpf(cd["si2019_c_m_s"])
        e_SI = mp.mpf(cd["si2019_e_C"])
        hbar_SI = h_SI / (mp.mpf(2) * mp.pi)
        M_Pl_GeV = mp.sqrt(hbar_SI * c_SI / G_N_obs) * (c_SI**2) / (mp.mpf("1e9") * e_SI)
        M_Pl_bar_GeV = M_Pl_GeV / sqrt_8pi

        G_N_obs_a = flint.arb(cd["newton_G_m3_kg_s2"])
        h_SI_a = flint.arb(cd["si2019_h_J_s"])
        c_SI_a = flint.arb(cd["si2019_c_m_s"])
        e_SI_a = flint.arb(cd["si2019_e_C"])
        hbar_SI_a = h_SI_a / (flint.arb(2) * pi_a)
        M_Pl_GeV_a = (hbar_SI_a * c_SI_a / G_N_obs_a).sqrt() * (c_SI_a**2) / (flint.arb("1e9") * e_SI_a)
        M_Pl_bar_GeV_a = M_Pl_GeV_a / sqrt_8pi_a
        track(M_Pl_GeV_a, M_Pl_GeV)
        track(M_Pl_bar_GeV_a, M_Pl_bar_GeV)

        # All 4 Super-K-allowed #21778 unification chains
        chains = [
            "Bidoublet_100__p45vR__k22__kH1__WHfin",
            "Bidoublet_100__k15__k22__kH1__WHfin",
            "Doublet_110__p45vR__Seesaw_k12__kH1__bare",
            "HiggsPair_010__p54MWR__k23__NH1__WHfin",
        ]

        def build_arms_for_chain(
            u_gut: mp.mpf, u_gut_a: flint.arb
        ) -> list[tuple[str, str, str, mp.mpf, flint.arb]]:
            inv_S4 = mp.mpf(1) / S_cell4
            inv_S4_a = flint.arb(1) / S_cell4_a
            inv_hb2 = mp.mpf(1) / hbar_q0_sq
            inv_hb2_a = flint.arb(1) / hbar_q0_sq_a
            two_pi = mp.mpf(2) * mp.pi
            two_pi_a = flint.arb(2) * pi_a
            four_pi = mp.mpf(4) * mp.pi
            four_pi_a = flint.arb(4) * pi_a
            return [
                # Category I: First-Principles Tree-Level A_4* Regge-Wilson Equipartition (sqrt(alpha_GUT^-1))
                (
                    "G1_ReggeWilson_CellEq_SU5_T1_2",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(W_CFL * u_GUT / (2 pi Sigma_R)) [SU(5) fund T_R=1/2, Lambda_cell=V_cell^-1/4]",
                    mp.sqrt(W_CFL * u_gut / (two_pi * Sigma_R)),
                    (W_CFL_a * u_gut_a / (two_pi_a * Sigma_R_a)).sqrt(),
                ),
                (
                    "G2_ReggeWilson_CellEq_SO10_10_T1",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(W_CFL * u_GUT / (4 pi Sigma_R)) [SO(10) vector T_R=1]",
                    mp.sqrt(W_CFL * u_gut / (four_pi * Sigma_R)),
                    (W_CFL_a * u_gut_a / (four_pi_a * Sigma_R_a)).sqrt(),
                ),
                (
                    "G3_ReggeWilson_CellEq_SO10_16_T2",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(W_CFL * u_GUT / (8 pi Sigma_R)) [SO(10) spinor T_R=2]",
                    mp.sqrt(W_CFL * u_gut / (mp.mpf(8) * mp.pi * Sigma_R)),
                    (W_CFL_a * u_gut_a / (flint.arb(8) * pi_a * Sigma_R_a)).sqrt(),
                ),
                (
                    "G4_ReggeWilson_CellEq_SO10_45_T8",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(W_CFL * u_GUT / (32 pi Sigma_R)) [SO(10) adjoint T_R=8]",
                    mp.sqrt(W_CFL * u_gut / (mp.mpf(32) * mp.pi * Sigma_R)),
                    (W_CFL_a * u_gut_a / (flint.arb(32) * pi_a * Sigma_R_a)).sqrt(),
                ),
                (
                    "G5_ReggeWilson_BZCutoff_SU5",
                    "Cat1_TreeLevel_ReggeWilson",
                    "2 pi * sqrt(W_CFL * u_GUT / (2 pi Sigma_R)) [Brillouin-zone cutoff 2 pi V_cell^-1/4]",
                    two_pi * mp.sqrt(W_CFL * u_gut / (two_pi * Sigma_R)),
                    two_pi_a * (W_CFL_a * u_gut_a / (two_pi_a * Sigma_R_a)).sqrt(),
                ),
                (
                    "G6_VoronoiHodge_DualWeight_Sqrt",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(W_CFL * u_GUT / (2 pi)) [CFL Hodge-star total weight]",
                    mp.sqrt(W_CFL * u_gut / two_pi),
                    (W_CFL_a * u_gut_a / two_pi_a).sqrt(),
                ),
                (
                    "G7_VoronoiDualArea_SigmaV_Sqrt",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(Sigma_V * u_GUT / (2 pi)) [Voronoi dual-area Regge weight]",
                    mp.sqrt(Sigma_V * u_gut / two_pi),
                    (Sigma_V_a * u_gut_a / two_pi_a).sqrt(),
                ),
                (
                    "G8_Regge50Hinge_SigmaR_Sqrt",
                    "Cat1_TreeLevel_ReggeWilson",
                    "sqrt(Sigma_R * u_GUT / (2 pi)) [50-hinge dimensionless Regge sum]",
                    mp.sqrt(Sigma_R * u_gut / two_pi),
                    (Sigma_R_a * u_gut_a / two_pi_a).sqrt(),
                ),
                # Category II: Non-Fitted q-Deformed & Linear-in-u_GUT / Aether-Cell Dressings
                (
                    "Q1_CFL_Linear_uGUT_over_2pi",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "W_CFL * u_GUT / (2 pi)",
                    W_CFL * u_gut / two_pi,
                    W_CFL_a * u_gut_a / two_pi_a,
                ),
                (
                    "Q2_CFL_over_4pi_S_cell4",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "(W_CFL / (4 pi)) / S_{cell,4}(q_0)",
                    (W_CFL / four_pi) * inv_S4,
                    (W_CFL_a / four_pi_a) * inv_S4_a,
                ),
                (
                    "Q3_W_CFL_over_SigmaR_S_cell4",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "(W_CFL / Sigma_R) / S_{cell,4}(q_0)",
                    ratio_W_SigmaR * inv_S4,
                    ratio_W_SigmaR_a * inv_S4_a,
                ),
                (
                    "Q4_q2_over_S_cell4",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "[2]_q / S_{cell,4}(q_0)",
                    q2 * inv_S4,
                    q2_a * inv_S4_a,
                ),
                (
                    "Q5_q3_over_S_cell4",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "[3]_q / S_{cell,4}(q_0)",
                    q3 * inv_S4,
                    q3_a * inv_S4_a,
                ),
                (
                    "Q6_q3_over_hbar_q0_sq",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "[3]_q / hbar_{q_0}^2",
                    q3 * inv_hb2,
                    q3_a * inv_hb2_a,
                ),
                (
                    "Q7_N2_50_uGUT_over_2pi",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "N_2 * u_GUT / (2 pi) = 50 * u_GUT / (2 pi)",
                    mp.mpf(50) * u_gut / two_pi,
                    flint.arb(50) * u_gut_a / two_pi_a,
                ),
                (
                    "Q8_SigmaR_over_2pi_hbar_q0_sq",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "(Sigma_R / (2 pi)) / hbar_{q_0}^2",
                    (Sigma_R / two_pi) * inv_hb2,
                    (Sigma_R_a / two_pi_a) * inv_hb2_a,
                ),
                (
                    "Q9_N4_24_over_2pi_S_cell4",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "(N_4 / (2 pi)) / S_{cell,4}(q_0) = (24 / (2 pi)) / S_{cell,4}(q_0)",
                    (mp.mpf(24) / two_pi) * inv_S4,
                    (flint.arb(24) / two_pi_a) * inv_S4_a,
                ),
                (
                    "Q10_SigmaR_times_sqrt_uGUT_over_2pi",
                    "Cat2_QDeformed_Or_Linear_Dressing",
                    "Sigma_R * sqrt(u_GUT / (2 pi))",
                    Sigma_R * mp.sqrt(u_gut / two_pi),
                    Sigma_R_a * (u_gut_a / two_pi_a).sqrt(),
                ),
            ]

        all_chain_results: dict[str, Any] = {}
        max_tree_level_rbar = mp.mpf(0)
        min_tree_level_gn_factor = mp.mpf("1e99")
        any_tree_level_closes_1pct = False
        any_arm_closes_1pct = False

        for ch_key in chains:
            row = w_so10[ch_key]
            M_GUT = mp.mpf(10) ** mp.mpf(row["log10_M_U_GeV"])
            M_GUT_a = flint.arb(10) ** flint.arb(row["log10_M_U_GeV"])
            u_GUT = mp.mpf(row["inv_alpha_U"])
            u_GUT_a = flint.arb(row["inv_alpha_U"])
            R_bar_obs = M_Pl_bar_GeV / M_GUT
            R_bar_obs_a = M_Pl_bar_GeV_a / M_GUT_a
            track(M_GUT_a, M_GUT)
            track(R_bar_obs_a, R_bar_obs)

            arm_rows: list[dict[str, Any]] = []
            for arm_id, cat, formula, r_cand, r_cand_a in build_arms_for_chain(u_GUT, u_GUT_a):
                track(r_cand_a, r_cand)
                M_Pl_bar_pred = r_cand * M_GUT
                M_Pl_pred = sqrt_8pi * M_Pl_bar_pred
                ratio_MPl = M_Pl_pred / M_Pl_GeV
                ratio_GN = (M_Pl_GeV / M_Pl_pred) ** 2
                G_N_pred = G_N_obs * ratio_GN

                M_Pl_pred_a = sqrt_8pi_a * r_cand_a * M_GUT_a
                ratio_GN_a = (M_Pl_GeV_a / M_Pl_pred_a) ** 2
                track(M_Pl_pred_a, M_Pl_pred)
                track(ratio_GN_a, ratio_GN)

                pct_MPl = (ratio_MPl - mp.mpf(1)) * mp.mpf(100)
                dex_MPl = mp.log10(ratio_MPl)
                pct_GN = (ratio_GN - mp.mpf(1)) * mp.mpf(100)
                dex_GN = mp.log10(ratio_GN)
                closes_1pct = bool(abs(pct_GN) < mp.mpf(1))
                if closes_1pct:
                    any_arm_closes_1pct = True
                if cat == "Cat1_TreeLevel_ReggeWilson":
                    if r_cand > max_tree_level_rbar:
                        max_tree_level_rbar = r_cand
                    if ratio_GN < min_tree_level_gn_factor:
                        min_tree_level_gn_factor = ratio_GN
                    if closes_1pct:
                        any_tree_level_closes_1pct = True

                arm_rows.append(
                    {
                        "arm_id": arm_id,
                        "category": cat,
                        "formula": formula,
                        "R_bar_cand_85dps": _arb_str(r_cand_a, OUT_DPS),
                        "R_bar_cand_short": fmt(r_cand, SHORT_DPS),
                        "M_Pl_bar_pred_GeV_short": fmt(M_Pl_bar_pred, SHORT_DPS),
                        "M_Pl_pred_GeV_short": fmt(M_Pl_pred, SHORT_DPS),
                        "G_N_pred_m3_kg_s2_short": fmt(G_N_pred, SHORT_DPS),
                        "M_Pl_pred_over_obs_short": fmt(ratio_MPl, SHORT_DPS),
                        "M_Pl_pct_residual_short": fmt(pct_MPl, SHORT_DPS),
                        "M_Pl_dex_residual_short": fmt(dex_MPl, SHORT_DPS),
                        "G_N_pred_over_obs_short": fmt(ratio_GN, SHORT_DPS),
                        "G_N_pct_residual_short": fmt(pct_GN, SHORT_DPS),
                        "G_N_dex_residual_short": fmt(dex_GN, SHORT_DPS),
                        "closes_G_N_within_1pct": closes_1pct,
                    }
                )

            all_chain_results[ch_key] = {
                "log10_M_GUT_GeV_short": fmt(mp.log10(M_GUT), SHORT_DPS),
                "inv_alpha_GUT_short": fmt(u_GUT, SHORT_DPS),
                "observed_R_bar_UV_85dps": _arb_str(R_bar_obs_a, OUT_DPS),
                "observed_R_bar_UV_short": fmt(R_bar_obs, SHORT_DPS),
                "arms": arm_rows,
            }

        wb = WitnessBuilder(
            "f26-a4star-regge-hilbert-vs-wilson-action",
            engine="flint+mpmath+sympy",
            output_dir=_HERE,
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_a4star_geometry_and_stage_t2_zero_defects",
            computed=str(sympy_res["defect_count"]),
            expected="0",
            tolerance="0",
            source="Exact 4D Pi_4/A_4* enumeration, CFL Wilson isotropy=1, Regge=1, & Lean Stage-T2 identities",
        )
        wb.add_assertion(
            "max_flint_384bit_vs_mpmath_115dps_rel_diff",
            computed=fmt(max_flint_mp_diff, OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Independent python-flint arb (384-bit) vs mpmath (115-dps) cross-certification",
        )
        wb.add_assertion(
            "a4star_hodge_star_exact_3_to_1_and_6Vcell_sum_rule",
            computed=fmt(abs(w_I / w_II - mp.mpf(3)) + abs(sum_AAstar / V_cell - mp.mpf(6)), OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Exact A_4* Voronoi Hodge-star ratio w_I/w_II = 3 and bivector volume sum rule = 6 V_cell",
        )
        wb.add_assertion(
            "tree_level_regge_wilson_obstruction_below_16",
            computed="1"
            if (max_tree_level_rbar < mp.mpf(16) and not any_tree_level_closes_1pct)
            else "0",
            expected="1",
            tolerance="0",
            source="First-principles tree-level A_4* Regge-Wilson equipartition ceiling R_bar < 16 vs observed [68.5, 500.5]",
        )
        wb.add_assertion(
            "honest_f26_remains_open_zero_fake_retirements",
            computed="1" if (not any_arm_closes_1pct) else "0",
            expected="1",
            tolerance="0",
            source="Brutal-honesty gate: no zero-fit arm closes G_N within < 1% across all 4 #21778 chains",
        )

        payload: dict[str, Any] = {
            "description": (
                "F26 Stage-2 Geometric Attack: Exact 4D A_4* Delaunay-Voronoi permutohedron Pi_4 "
                "combinatorics, Regge-Einstein-Hilbert hinge action vs Christ-Friedberg-Lee Wilson "
                "plaquette action (exact ratio = 1 continuum isotropy for both), tree-level sqrt(alpha_GUT^-1) "
                "obstruction proof, and non-fitted 18-arm geometric/q-dressed UV prefactor census "
                "across all 4 Super-K-allowed #21778 unification chains."
            ),
            "q0Anchor": "proton",
            "q0AnchorReason": "Standard QOU proton-mass-ratio anchor m_p/m_e (CODATA 2022).",
            "q0Value": fmt(q0, OUT_DPS),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "f26_verdict": "OPEN",
            "policy": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "uses_float64": False,
                "flint_prec_bits": FLINT_PREC_BITS,
                "mpmath_work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
            },
            "leanModule": "QOU.StandardModel.F26A4StarReggeHilbertVsWilsonActionBridge",
            "sympy_exact_verification": sympy_res,
            "a4star_exact_geometry_85dps": {
                "delaunay_f_vector_per_cell": [1, 15, 50, 60, 24],
                "voronoi_pi4_f_vector": [120, 240, 150, 30],
                "V_cell_85dps": _arb_str(V_cell_a, OUT_DPS),
                "V_simplex_85dps": _arb_str(V_simplex_a, OUT_DPS),
                "A_I_hex_dual_triangle_85dps": _arb_str(A_I_a, OUT_DPS),
                "A_II_sq_dual_triangle_85dps": _arb_str(A_II_a, OUT_DPS),
                "A_I_star_voronoi_hex_85dps": _arb_str(A_I_star_a, OUT_DPS),
                "A_II_star_voronoi_sq_85dps": _arb_str(A_II_star_a, OUT_DPS),
                "w_I_hodge_star_85dps": _arb_str(w_I_a, OUT_DPS),
                "w_II_hodge_star_85dps": _arb_str(w_II_a, OUT_DPS),
                "w_I_over_w_II_exact": "3",
                "W_CFL_total_wilson_weight_85dps": _arb_str(W_CFL_a, OUT_DPS),
                "W_CFL_short": fmt(W_CFL, SHORT_DPS),
                "sum_A_h_total_regge_area_85dps": _arb_str(sum_A_h_a, OUT_DPS),
                "sum_A_h_short": fmt(sum_A_h, SHORT_DPS),
                "sum_A_star_total_voronoi_area_85dps": _arb_str(sum_A_star_a, OUT_DPS),
                "sum_A_star_short": fmt(sum_A_star, SHORT_DPS),
                "sum_AAstar_over_V_cell_exact": "6",
                "Sigma_R_dimless_regge_area_85dps": _arb_str(Sigma_R_a, OUT_DPS),
                "Sigma_R_short": fmt(Sigma_R, SHORT_DPS),
                "Sigma_V_dimless_voronoi_area_85dps": _arb_str(Sigma_V_a, OUT_DPS),
                "Sigma_V_short": fmt(Sigma_V, SHORT_DPS),
                "W_CFL_over_sum_A_h_sqrt5_free_85dps": _arb_str(ratio_W_sumA_a, OUT_DPS),
                "W_CFL_over_Sigma_R_85dps": _arb_str(ratio_W_SigmaR_a, OUT_DPS),
            },
            "q0_aether_dressing_constants_85dps": {
                "q0_85dps": _arb_str(q0_a, OUT_DPS),
                "q2_85dps": _arb_str(q2_a, OUT_DPS),
                "q3_85dps": _arb_str(q3_a, OUT_DPS),
                "S_cell_4_85dps": _arb_str(S_cell4_a, OUT_DPS),
                "hbar_q0_sq_85dps": _arb_str(hbar_q0_sq_a, OUT_DPS),
                "Q_bulk0_85dps": _arb_str(Q_bulk0_a, OUT_DPS),
            },
            "stage2_a4star_census_by_chain": all_chain_results,
            "obstruction_summary": {
                "max_tree_level_R_bar_across_all_chains_short": fmt(max_tree_level_rbar, SHORT_DPS),
                "min_tree_level_G_N_pred_over_obs_short": fmt(min_tree_level_gn_factor, SHORT_DPS),
                "any_tree_level_arm_closes_1pct": any_tree_level_closes_1pct,
                "any_arm_closes_1pct": any_arm_closes_1pct,
                "honest_verdict": (
                    "F26 remains OPEN. Exact 4D A_4* Regge-Hilbert and CFL Wilson actions both achieve "
                    "exact ratio = 1 continuum isotropy, and tree-level equipartition obeys a strict "
                    "sqrt(alpha_GUT^-1) ceiling (R_bar < 16 vs observed [68.5, 500.5]). Non-fitted "
                    "q-deformed / linear-in-(1/S_{cell,4}) dressings straddle [68.5, 500.5] without a "
                    "first-principles derivation or < 1% G_N closure."
                ),
            },
            "cross_engine_max_rel_diff_85dps": fmt(max_flint_mp_diff, OUT_DPS),
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        out_path = Path(wb.save(extra=payload))
        doc = json.loads(out_path.read_text(encoding="utf-8"))
        doc["scriptFile"] = f"standard_model/{Path(__file__).name}"
        env_block = doc.get("environment")
        if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
            env_block.pop("cvxpy", None)
        out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")
        return {
            "witness_path": str(out_path),
            "max_rel_diff": fmt(max_flint_mp_diff, 6),
            "all_passed": all(a.passed for a in wb.assertions),
        }


def main() -> None:
    res = run_probe()
    print(
        f"Wrote {res['witness_path']} "
        f"(all_passed={res['all_passed']}, max |FLINT - mpmath| = {res['max_rel_diff']})"
    )


if __name__ == "__main__":
    main()
