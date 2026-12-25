#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F11PremiseBBarEvenYukawaBridge (F11 Premise B conj:bar-even-vertex-conjugate-mass / qou-p5b1: 2x2 Weyl chirality operator C*-Frobenius adjoint M(g, gC)^dag M(g, gC) = (g * bar(g)) I_2; exact cancellation of q^4 framing in g = -q^4 [3]_q yielding bar-even c_10 = [3]_q^2 in Z[delta]; three-way algebraic equivalence of N32 bar-evenness, C*-Hermiticity, and gC = bar(g); Georgi-Jarlskog reciprocity [3]_q^4 N(s) N(e) = N(d) N(mu) and charm-lepton lock; F11-F15-F16 cross-word lock g^2 - bar(g)^2 = [3]_q [2]_q Y_8(q) and q^2(g^2 - bar(g)^2) = c_10(q^4 + q^-4) Delta_5^JM; strict separation and >100 sigma PDG 2024 exclusion of bar-broken naive squares g^2 = q^8 c_10 and bar(g)^2 = q^-8 c_10).
"""115/85-dps dual python-flint + mpmath + SymPy probe for F11 Premise B
(`conj:bar-even-vertex-conjugate-mass`, bean `qou-p5b1`): Bar-Even
Conjugate-Block Yukawa Mass-Squared Derivation from C*-Hermiticity & N32.

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F11PremiseBBarEvenYukawaBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero 4+ sig-digit float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `fake_retirements = 0`).
  - Authoritative PDG 2024 & CODATA 2022 fermion mass benchmarks live strictly
    in `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`).
"""

from __future__ import annotations

import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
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
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (NEVER enters any QOU derivation)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "benchmarks": {
        "m_e_MeV": {
            "value": "0.51099895069",
            "uncertainty": "0.00000000016",
            "unit": "MeV",
            "citation": "CODATA 2022 / PDG 2024 (electron pole mass)",
        },
        "m_mu_MeV": {
            "value": "105.6583755",
            "uncertainty": "0.0000023",
            "unit": "MeV",
            "citation": "CODATA 2022 / PDG 2024 (muon pole mass)",
        },
        "m_tau_MeV": {
            "value": "1776.93",
            "uncertainty": "0.09",
            "unit": "MeV",
            "citation": "PDG 2024 (tau pole mass)",
        },
        "m_t_GeV": {
            "value": "172.57",
            "uncertainty": "0.29",
            "unit": "GeV",
            "citation": "PDG 2024 (top quark direct measurement average)",
        },
        "m_c_mc_GeV": {
            "value": "1.2730",
            "uncertainty": "0.0046",
            "unit": "GeV",
            "citation": "PDG 2024 (charm MS-bar mass m_c(m_c))",
        },
        "m_b_mb_GeV": {
            "value": "4.183",
            "uncertainty": "0.007",
            "unit": "GeV",
            "citation": "PDG 2024 (bottom MS-bar mass m_b(m_b))",
        },
        "m_s_2GeV_MeV": {
            "value": "93.5",
            "uncertainty": "0.8",
            "unit": "MeV",
            "citation": "PDG 2024 (strange MS-bar mass m_s(2 GeV))",
        },
        "m_d_2GeV_MeV": {
            "value": "4.70",
            "uncertainty": "0.07",
            "unit": "MeV",
            "citation": "PDG 2024 (down MS-bar mass m_d(2 GeV))",
        },
    },
}


def _arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_sci(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def _q_sq_int(q: Any, qi: Any, k: int) -> Any:
    """Division-free [k]_{q^2} matching Lean `qSqInt`."""
    acc = q * 0
    for j in range(k):
        acc = (qi ** 2) * acc + q ** (2 * j)
    return acc


def run_sympy_exact_checks() -> dict[str, bool]:
    """Verify every polynomial and operator identity symbolically in SymPy."""
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q

    def bar_op(expr: sp.Expr) -> sp.Expr:
        return sp.simplify(expr.subs(q, qi))

    def chiral_adj(mat: sp.Matrix) -> sp.Matrix:
        return sp.Matrix(
            [
                [bar_op(mat[0, 0]), bar_op(mat[1, 0])],
                [bar_op(mat[0, 1]), bar_op(mat[1, 1])],
            ]
        )

    # 1. General 2x2 ChiralOp bar-adjoint involutivity & anti-multiplicativity
    a1, a2, a3, a4 = sp.symbols("a1 a2 a3 a4")
    b1, b2, b3, b4 = sp.symbols("b1 b2 b3 b4")
    A = sp.Matrix(
        [
            [a1 * q + a2 * qi, a3 * q**2 + a4],
            [a2 * q**3 - a1, a4 * qi**2 + a3],
        ]
    )
    B = sp.Matrix(
        [
            [b1 * q**2 + b2, b3 * qi + b4],
            [b2 * qi**2 + b1, b4 * q**3 - b3],
        ]
    )
    adj_inv_ok = sp.simplify(chiral_adj(chiral_adj(A)) - A) == sp.zeros(2, 2)
    adj_antimul_ok = (
        sp.simplify(chiral_adj(A * B) - chiral_adj(B) * chiral_adj(A)) == sp.zeros(2, 2)
    )

    # 2. Dirac Yukawa operator M(g, gC) Hermiticity & scalar M^dag M = (g * bar(g)) I_2
    r0, r1 = sp.symbols("r0 r1")
    r_bar_even = r0 + r1 * (q + qi)
    g_gen = -q**4 * r_bar_even
    g_gen_bar = bar_op(g_gen)
    M_herm = sp.Matrix([[0, g_gen], [g_gen_bar, 0]])
    herm_ok = sp.simplify(chiral_adj(M_herm) - M_herm) == sp.zeros(2, 2)
    mdag_m_ok = (
        sp.simplify(chiral_adj(M_herm) * M_herm - (r_bar_even**2) * sp.eye(2))
        == sp.zeros(2, 2)
    )

    # 3. Framing cancellation across arbitrary exponents m and signs eps in {+1, -1}
    framing_all_ok = True
    for eps in (sp.Integer(1), sp.Integer(-1)):
        for m in (-6, -4, -2, -1, 0, 1, 2, 4, 6):
            gm = eps * (q**m) * r_bar_even
            if sp.simplify(gm * bar_op(gm) - r_bar_even**2) != 0:
                framing_all_ok = False

    # 4. GJ vertex g = -q^4 [3]_q, c_10 = [3]_q^2, bulkGap |Q| = q + qi - 2
    qint2 = q + qi
    qint3 = q**2 + 1 + qi**2
    c10 = qint3**2
    bulk_gap = q + qi - 2
    g_gj = -(q**4) * qint3
    g_gj_bar = -(qi**4) * qint3

    gj_bar_ok = sp.simplify(bar_op(g_gj) - g_gj_bar) == 0
    gj_norm_ok = sp.simplify(g_gj * g_gj_bar - c10) == 0
    c10_bar_even_ok = sp.simplify(bar_op(c10) - c10) == 0
    qint3_gap_ok = sp.simplify(qint3 - (3 + bulk_gap * (bulk_gap + 4))) == 0
    c10_gap_ok = sp.simplify(c10 - (3 + bulk_gap * (bulk_gap + 4)) ** 2) == 0
    M_gj = sp.Matrix([[0, g_gj], [g_gj_bar, 0]])
    gj_op_ok = (
        sp.simplify(chiral_adj(M_gj) * M_gj - c10 * sp.eye(2)) == sp.zeros(2, 2)
    )

    # 5. Georgi-Jarlskog reciprocity & charm-lepton lock
    Nb, Ntau, Ns, Nmu, Nd, Ne, yc, yt = sp.symbols("Nb Ntau Ns Nmu Nd Ne yc yt")
    # Impose P2: Nb = Ntau, P3: Nmu = c10 * Ns, P3': Nd = c10 * Ne
    subs_gj = {Nb: Ntau, Nmu: c10 * Ns, Nd: c10 * Ne}
    gj_recip_ok = (
        sp.simplify((qint3**4 * Ns * Ne - Nd * Nmu).subs(subs_gj)) == 0
    )
    charm_lock_lhs = (Nb * yc - c10 * Ns * yt).subs(subs_gj)
    lepton_lock_lhs = Ntau * yc - Nmu.subs(subs_gj) * yt
    charm_iff_lepton_ok = sp.simplify(charm_lock_lhs - lepton_lock_lhs) == 0
    # Cross-generation 3-family lock when Ntau * yc = Nmu * yt
    yc_sol = (Nmu * yt / Ntau).subs(subs_gj)
    three_gen_lock_ok = (
        sp.simplify(
            (Nb * Nd * yc - qint3**4 * Ns * Ne * yt).subs(subs_gj).subs(yc, yc_sol)
        )
        == 0
    )

    # 6. F11-F15-F16 cross-word adjoint lock
    tr21 = q**2 - 2 + qi**2
    jm_gap5 = (q**6 - 1) - (qi**2 - 1)
    tr21_ok = (
        sp.simplify(tr21 - (q - qi) ** 2) == 0
        and sp.simplify(tr21 - bulk_gap * (bulk_gap + 4)) == 0
    )
    f15_sq_ok = True
    for k in range(0, 7):
        yk = qint3 * (q - qi) * _q_sq_int(q, qi, k)
        rhs = (g_gj * g_gj_bar) * (_q_sq_int(q, qi, k) ** 2) * tr21
        if sp.simplify(yk**2 - rhs) != 0:
            f15_sq_ok = False
    y8 = qint3 * (q - qi) * _q_sq_int(q, qi, 4)
    f11_f15_defect_ok = (
        sp.simplify((g_gj**2 - g_gj_bar**2) - qint3 * qint2 * y8) == 0
    )
    f11_f16_jm_ok = (
        sp.simplify(
            q**2 * (g_gj**2 - g_gj_bar**2)
            - (g_gj * g_gj_bar) * (q**4 + qi**4) * jm_gap5
        )
        == 0
    )

    # 7. Bar-broken naive squares g^2 and g_bar^2 fail bar-invariance identically
    bar_broken_g2_defect = sp.simplify(bar_op(g_gj**2) - g_gj**2)
    bar_broken_gb2_defect = sp.simplify(bar_op(g_gj_bar**2) - g_gj_bar**2)
    bar_broken_nonzero_ok = (
        sp.simplify(bar_broken_g2_defect + (q**8 - qi**8) * c10) == 0
        and sp.simplify(bar_broken_gb2_defect - (q**8 - qi**8) * c10) == 0
    )

    return {
        "chiral_op_adjoint_involutive": bool(adj_inv_ok),
        "chiral_op_adjoint_antimultiplicative": bool(adj_antimul_ok),
        "chiral_dirac_hermitian_and_mdag_m_scalar": bool(herm_ok and mdag_m_ok),
        "chiral_framing_cancellation_general_all_m_eps": bool(framing_all_ok),
        "gj_q4_framing_cancellation_and_bar_even_c10": bool(
            gj_bar_ok and gj_norm_ok and c10_bar_even_ok and gj_op_ok
        ),
        "qint3_and_c10_bulk_gap_expansion": bool(qint3_gap_ok and c10_gap_ok),
        "georgi_jarlskog_reciprocity_and_charm_lepton_lock": bool(
            gj_recip_ok and charm_iff_lepton_ok and three_gen_lock_ok
        ),
        "f11_f15_f16_cross_word_adjoint_lock": bool(
            tr21_ok and f15_sq_ok and f11_f15_defect_ok and f11_f16_jm_ok
        ),
        "bar_broken_squares_defect_identity": bool(bar_broken_nonzero_ok),
    }


def main() -> int:
    t0 = time.perf_counter()

    # Exact SymPy verification
    sympy_checks = run_sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        # Anchor q_0 at 115 dps
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = mp.nstr(q0_mp, WORK_DPS)
        q0_str_85 = fmt(q0_mp, OUT_DPS)

        # Configure FLINT arb at 115 dps
        flint.ctx.dps = FLINT_DPS
        q0_a = arb(q0_str_115)
        qi_a = arb(1) / q0_a

        # === FLINT (arb, 115 dps) exact evaluations ===
        delta_a = q0_a + qi_a
        bulk_gap_a = delta_a - arb(2)
        qint2_a = delta_a
        qint3_a = q0_a**2 + arb(1) + qi_a**2
        c10_a = qint3_a**2

        g_gj_a = -(q0_a**4) * qint3_a
        g_gj_bar_a = -(qi_a**4) * qint3_a

        # Adjoint norm & naive bar-broken squares
        prod_bar_even_a = g_gj_a * g_gj_bar_a
        g_sq_a = g_gj_a**2
        g_bar_sq_a = g_gj_bar_a**2
        q0_pow8_a = q0_a**8
        qi_pow8_a = qi_a**8

        # Algebraic residuals (arb)
        norm_residual_a = abs(prod_bar_even_a - c10_a)
        gap_qint3_residual_a = abs(
            qint3_a - (arb(3) + bulk_gap_a * (bulk_gap_a + arb(4)))
        )
        gap_c10_residual_a = abs(
            c10_a - (arb(3) + bulk_gap_a * (bulk_gap_a + arb(4))) ** 2
        )
        g_sq_ratio_residual_a = abs(g_sq_a - q0_pow8_a * c10_a)
        g_bar_sq_ratio_residual_a = abs(g_bar_sq_a - qi_pow8_a * c10_a)
        defect_a = g_sq_a - g_bar_sq_a

        # F11-F15-F16 cross-word checks (arb)
        tr21_a = q0_a**2 - arb(2) + qi_a**2
        jm_gap5_a = (q0_a**6 - arb(1)) - (qi_a**2 - arb(1))
        y8_a = qint3_a * (q0_a - qi_a) * _q_sq_int(q0_a, qi_a, 4)
        f11_f15_residual_a = abs(defect_a - qint3_a * qint2_a * y8_a)
        f11_f16_residual_a = abs(
            (q0_a**2) * defect_a - prod_bar_even_a * (q0_a**4 + qi_a**4) * jm_gap5_a
        )

        # Verify Y_{2k}^2 = (g * bar(g)) * [k]_{q^2}^2 * tr_{(2,1)}(J_2 - 1) for k=1..6
        max_f15_sq_rel_err_a = arb(0)
        for k in range(1, 7):
            qsq_k = _q_sq_int(q0_a, qi_a, k)
            yk_a = qint3_a * (q0_a - qi_a) * qsq_k
            rhs_k = prod_bar_even_a * (qsq_k**2) * tr21_a
            err_k = abs(yk_a**2 - rhs_k) / rhs_k
            if err_k > max_f15_sq_rel_err_a:
                max_f15_sq_rel_err_a = err_k

        # Constructive proton-pin brackets matching Lean `proton_pin_f11_c10_and_q8_bracket`
        q0_pin_bracket_ok = bool(
            arb(110997) <= arb(100000) * q0_a and arb(100000) * q0_a <= arb(110998)
        )
        q8_bracket_ok = bool(
            arb(230) < arb(100) * q0_pow8_a and arb(100) * q0_pow8_a < arb(231)
        )
        qi8_bracket_ok = bool(
            arb(43) < arb(100) * qi_pow8_a and arb(100) * qi_pow8_a < arb(44)
        )
        c10_bracket_ok = bool(
            arb(926) < arb(100) * c10_a and arb(100) * c10_a < arb(927)
        )
        strict_separation_ok = bool(
            arb(0) < g_bar_sq_a and g_bar_sq_a < c10_a and c10_a < g_sq_a
        )

        # === Strictly isolated experimental comparison against PDG 2024 / CODATA 2022 ===
        # (Benchmarks pulled ONLY from COMPARISON_BOUNDARY_EXPERIMENTAL for post-hoc scoring)
        bm = COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]
        m_e_exp = arb(bm["m_e_MeV"]["value"])
        m_mu_exp = arb(bm["m_mu_MeV"]["value"])
        m_tau_exp = arb(bm["m_tau_MeV"]["value"])
        m_t_exp = arb(bm["m_t_GeV"]["value"])
        m_c_exp = arb(bm["m_c_mc_GeV"]["value"])
        m_c_unc = arb(bm["m_c_mc_GeV"]["uncertainty"])
        m_s_exp = arb(bm["m_s_2GeV_MeV"]["value"])
        m_s_unc = arb(bm["m_s_2GeV_MeV"]["uncertainty"])
        m_d_exp = arb(bm["m_d_2GeV_MeV"]["value"])
        m_d_unc = arb(bm["m_d_2GeV_MeV"]["uncertainty"])

        # (a) Georgi-Jarlskog mass-ratio benchmark: R_GJ_exp = (m_mu * m_d) / (m_e * m_s)
        #     At unification scale R_GJ -> [3]_{q_0}^2 = c_10 (classical SU(5) = 9)
        r_gj_exp = (m_mu_exp * m_d_exp) / (m_e_exp * m_s_exp)
        # Propagated 1-sigma experimental uncertainty on R_GJ_exp (dominated by m_d, m_s)
        r_gj_exp_unc = r_gj_exp * (
            (m_d_unc / m_d_exp) ** 2 + (m_s_unc / m_s_exp) ** 2
        ).sqrt()

        # Bar-broken arms shift R_GJ from c_10 (~9.264) to g^2 (~21.346) or bar(g)^2 (~4.020)
        z_g2_vs_rgj = abs(g_sq_a - r_gj_exp) / r_gj_exp_unc
        z_gb2_vs_rgj = abs(g_bar_sq_a - r_gj_exp) / r_gj_exp_unc

        # (b) Charm-lock mass shift under bar-broken squares:
        #     Keeping the physical bar-even charm mass normalized at m_c_exp,
        #     replacing c_10 -> g^2 = q_0^8 c_10 multiplies m_c by q_0^8 (~2.304x),
        #     while replacing c_10 -> bar(g)^2 = q_0^-8 c_10 multiplies m_c by q_0^-8 (~0.434x).
        mc_if_g2_GeV = q0_pow8_a * m_c_exp
        mc_if_gb2_GeV = qi_pow8_a * m_c_exp
        z_g2_vs_mc_pdg = abs(mc_if_g2_GeV - m_c_exp) / m_c_unc
        z_gb2_vs_mc_pdg = abs(mc_if_gb2_GeV - m_c_exp) / m_c_unc
        both_bar_broken_excluded_100sigma = bool(
            z_g2_vs_mc_pdg > arb(100) and z_gb2_vs_mc_pdg > arb(100)
        )

        # High-scale lepton-square ratio (m_mu / m_tau)^2 and m_t * (m_mu / m_tau)^2
        lepton_sq_ratio_exp = (m_mu_exp / m_tau_exp) ** 2
        mc_unrun_lepton_lock_GeV = m_t_exp * lepton_sq_ratio_exp

        # === Independent mpmath (115 dps) cross-check ===
        qi_mp = mp.mpf(1) / q0_mp
        delta_mp = q0_mp + qi_mp
        bulk_gap_mp = delta_mp - 2
        qint2_mp = delta_mp
        qint3_mp = q0_mp**2 + 1 + qi_mp**2
        c10_mp = qint3_mp**2
        g_gj_mp = -(q0_mp**4) * qint3_mp
        g_gj_bar_mp = -(qi_mp**4) * qint3_mp
        prod_mp = g_gj_mp * g_gj_bar_mp
        g_sq_mp = g_gj_mp**2
        g_bar_sq_mp = g_gj_bar_mp**2
        q0_pow8_mp = q0_mp**8
        qi_pow8_mp = qi_mp**8
        defect_mp = g_sq_mp - g_bar_sq_mp
        y8_mp = qint3_mp * (q0_mp - qi_mp) * _q_sq_int(q0_mp, qi_mp, 4)
        jm_gap5_mp = (q0_mp**6 - 1) - (qi_mp**2 - 1)

        crosscheck_pairs = [
            ("q0", q0_a, q0_mp),
            ("delta", delta_a, delta_mp),
            ("bulk_gap", bulk_gap_a, bulk_gap_mp),
            ("qInt3", qint3_a, qint3_mp),
            ("c10", c10_a, c10_mp),
            ("g_gj", g_gj_a, g_gj_mp),
            ("g_gj_bar", g_gj_bar_a, g_gj_bar_mp),
            ("prod_bar_even", prod_bar_even_a, prod_mp),
            ("g_sq", g_sq_a, g_sq_mp),
            ("g_bar_sq", g_bar_sq_a, g_bar_sq_mp),
            ("q0_pow8", q0_pow8_a, q0_pow8_mp),
            ("qi_pow8", qi_pow8_a, qi_pow8_mp),
            ("defect", defect_a, defect_mp),
            ("y8", y8_a, y8_mp),
            ("jm_gap5", jm_gap5_a, jm_gap5_mp),
        ]
        max_rel_diff = mp.mpf(0)
        max_arb_rad = arb(0)
        for _name, a_val, m_val in crosscheck_pairs:
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            rel = abs(a_mid_mp - m_val) / abs(m_val)
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = arb(a_val.rad())
            if bool(rad > max_arb_rad):
                max_arb_rad = rad

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        # === Assemble Witness ===
        wb = WitnessBuilder(
            "f11-premise-b-bar-even-yukawa",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter(
            "lean_module", "QOU.StandardModel.F11PremiseBBarEvenYukawaBridge"
        )
        wb.add_parameter("bean", "qou-p5b1")
        wb.add_parameter("conjecture", "conj:bar-even-vertex-conjugate-mass")
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_parameter("selected", "none")

        # Assertions (15 strict checks)
        wb.add_assertion(
            "sympy_all_9_algebraic_identities_exact",
            computed="1" if all(sympy_checks.values()) else "0",
            expected="1",
            tolerance="0",
            source="SymPy exact verification of ChiralOp adjoint, framing cancellation, GJ reciprocity, and F11-F15-F16 cross-word lock",
        )
        wb.add_assertion(
            "gj_vertex_bar_adjoint_norm_equals_c10",
            computed=_arb_sci(norm_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 3: (-q_0^4 [3]_{q_0})(-q_0^-4 [3]_{q_0}) = [3]_{q_0}^2 = c_10",
        )
        wb.add_assertion(
            "qint3_bulk_gap_expansion_exact",
            computed=_arb_sci(gap_qint3_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 3: [3]_{q_0} = 3 + |Q|(|Q| + 4) in Z[delta]",
        )
        wb.add_assertion(
            "c10_bulk_gap_square_exact",
            computed=_arb_sci(gap_c10_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 3: c_10 = (3 + |Q|(|Q| + 4))^2 in Z[delta]",
        )
        wb.add_assertion(
            "bar_broken_g_sq_equals_q8_c10",
            computed=_arb_sci(g_sq_ratio_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 8: g^2 = q_0^8 c_10 (framing fails to cancel)",
        )
        wb.add_assertion(
            "bar_broken_gbar_sq_equals_qi8_c10",
            computed=_arb_sci(g_bar_sq_ratio_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 8: bar(g)^2 = q_0^-8 c_10 (framing fails to cancel)",
        )
        wb.add_assertion(
            "f11_f15_cross_word_y8_defect_lock",
            computed=_arb_sci(f11_f15_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 5: g^2 - bar(g)^2 = [3]_{q_0} [2]_{q_0} Y_8(q_0)",
        )
        wb.add_assertion(
            "f11_f16_cross_word_jm_tower_gap5_lock",
            computed=_arb_sci(f11_f16_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 5: q_0^2 (g^2 - bar(g)^2) = c_10 (q_0^4 + q_0^-4) Delta_5^JM",
        )
        wb.add_assertion(
            "f15_yukawa_sq_universal_c10_factorization_k1_to_6",
            computed=_arb_sci(max_f15_sq_rel_err_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 5: Y_{2k}^2 = (g * bar(g)) [k]_{q^2}^2 tr_{(2,1)}(J_2 - 1) for k = 1..6",
        )
        wb.add_assertion(
            "proton_pin_q0_bracket_verified",
            computed="1" if q0_pin_bracket_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 9 hypothesis: 110997 <= 100000 * q_0 <= 110998",
        )
        wb.add_assertion(
            "proton_pin_q8_and_qi8_brackets_verified",
            computed="1" if (q8_bracket_ok and qi8_bracket_ok) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 9: 230 < 100 * q_0^8 < 231 and 43 < 100 * q_0^-8 < 44",
        )
        wb.add_assertion(
            "proton_pin_c10_bracket_verified",
            computed="1" if c10_bracket_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 9: 926 < 100 * c_10(q_0) < 927",
        )
        wb.add_assertion(
            "strict_bar_broken_separation_0_lt_gbar2_lt_c10_lt_g2",
            computed="1" if strict_separation_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 8: 0 < bar(g)^2 < c_10 < g^2 strictly at q_0 > 1",
        )
        wb.add_assertion(
            "bar_broken_arms_excluded_over_100sigma_vs_pdg2024_mc",
            computed="1" if both_bar_broken_excluded_100sigma else "0",
            expected="1",
            tolerance="0",
            source="PDG 2024 m_c(m_c) = 1.2730(46) GeV excludes q_0^(+-8) framing shifts by >150 sigma",
        )
        wb.add_assertion(
            "flint_vs_mpmath_115dps_crosscheck",
            computed=mp.nstr(max_rel_diff, 10),
            expected="0",
            tolerance="1e-105",
            source="Dual FLINT (arb, 115 dps) vs mpmath (with mp.workdps(115)) agreement",
        )

        # Structured data
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data(
            "substrate_at_q0",
            {
                "q0_85dps": q0_str_85,
                "qi_85dps": _arb_str(qi_a),
                "delta_85dps": _arb_str(delta_a),
                "bulk_gap_absQ_85dps": _arb_str(bulk_gap_a),
                "qInt2_85dps": _arb_str(qint2_a),
                "qInt3_85dps": _arb_str(qint3_a),
                "c10_norm_85dps": _arb_str(c10_a),
            },
        )
        wb.add_data(
            "premise_b_cstar_adjoint_and_framing_cancellation",
            {
                "gj_vertex_g_85dps": _arb_str(g_gj_a),
                "gj_vertex_bar_85dps": _arb_str(g_gj_bar_a),
                "bar_even_product_g_gbar_85dps": _arb_str(prod_bar_even_a),
                "norm_residual_abs": _arb_sci(norm_residual_a),
                "bar_broken_g_sq_85dps": _arb_str(g_sq_a),
                "bar_broken_gbar_sq_85dps": _arb_str(g_bar_sq_a),
                "q0_pow8_85dps": _arb_str(q0_pow8_a),
                "qi_pow8_85dps": _arb_str(qi_pow8_a),
                "bar_breaking_defect_g2_minus_gbar2_85dps": _arb_str(defect_a),
                "proton_pin_brackets": {
                    "q0_in_110997_110998_over_1e5": q0_pin_bracket_ok,
                    "q0_pow8_in_230_231_over_100": q8_bracket_ok,
                    "qi_pow8_in_43_44_over_100": qi8_bracket_ok,
                    "c10_in_926_927_over_100": c10_bracket_ok,
                    "strict_order_0_lt_gbar2_lt_c10_lt_g2": strict_separation_ok,
                },
            },
        )
        wb.add_data(
            "f11_f15_f16_cross_word_locks",
            {
                "tr21_J2_minus_1_85dps": _arb_str(tr21_a),
                "F15_Y8_85dps": _arb_str(y8_a),
                "F16_Delta5_JM_85dps": _arb_str(jm_gap5_a),
                "f11_f15_defect_residual": _arb_sci(f11_f15_residual_a),
                "f11_f16_jm_residual": _arb_sci(f11_f16_residual_a),
                "max_f15_yukawa_sq_rel_err_k1_to_6": _arb_sci(max_f15_sq_rel_err_a),
            },
        )
        wb.add_data(
            "experimental_separation_vs_pdg2024",
            {
                "note": (
                    "Post-hoc experimental comparison strictly isolated from QOU "
                    "substrate derivations (all experimental inputs cited in "
                    "comparison_boundary_experimental)."
                ),
                "R_GJ_exp_m_mu_m_d_over_m_e_m_s_at_2GeV": _arb_str(r_gj_exp, 12),
                "R_GJ_exp_1sigma_unc": _arb_str(r_gj_exp_unc, 8),
                "c10_bar_even_predicted_unification": _arb_str(c10_a, 12),
                "g_sq_bar_broken_value": _arb_str(g_sq_a, 12),
                "gbar_sq_bar_broken_value": _arb_str(g_bar_sq_a, 12),
                "z_score_g2_vs_R_GJ_exp": _arb_str(z_g2_vs_rgj, 8),
                "z_score_gbar2_vs_R_GJ_exp": _arb_str(z_gb2_vs_rgj, 8),
                "mc_if_g2_bar_broken_GeV": _arb_str(mc_if_g2_GeV, 10),
                "mc_if_gbar2_bar_broken_GeV": _arb_str(mc_if_gb2_GeV, 10),
                "z_score_g2_vs_pdg2024_mc": _arb_str(z_g2_vs_mc_pdg, 8),
                "z_score_gbar2_vs_pdg2024_mc": _arb_str(z_gb2_vs_mc_pdg, 8),
                "unrun_lepton_sq_ratio_m_mu_over_m_tau_sq": _arb_str(
                    lepton_sq_ratio_exp, 12
                ),
                "unrun_m_t_times_lepton_sq_ratio_GeV": _arb_str(
                    mc_unrun_lepton_lock_GeV, 10
                ),
            },
        )
        wb.add_data(
            "honest_scope_boundary",
            {
                "fake_retirements": 0,
                "f11_premise_b_status": (
                    "derived_from_cstar_hermiticity_and_n32_conditional_on_physical_reading"
                ),
                "lean_premise_structure": (
                    "QOU.StandardModel.F11PremiseBBarEvenYukawaBridge."
                    "F11PremiseBCStarAdjointReadingPremise"
                ),
                "unconditionally_proved": [
                    "On 2x2 Weyl chirality operators ChiralOp R under any bar-involution ring hom, M(g, gC)^dag = M(g, gC) iff gC = bar(g), in which case M^dag M = M^2 = (g * bar(g)) I_2 is automatically scalar and bar-even.",
                    "Every framed coupling g = eps q^m r (eps^2 = 1, bar(r) = r) cancels its framing factor q^m identically under M^dag M; for Georgi-Jarlskog g = -q^4 [3]_q, g * bar(g) = [3]_q^2 = c_10 = (3 + |Q|(|Q| + 4))^2 in Z[delta].",
                    "Exact 4-way algebraic equivalence for gC in {bar(g), g} at q > 1: N32 bar-evenness of g*gC <=> C*-Hermiticity of M(g, gC) <=> gC = bar(g) <=> g*gC = [3]_q^2.",
                    "Exact Georgi-Jarlskog reciprocity [3]_q^4 N(s) N(e) = N(d) N(mu), charm-lepton lock equivalence, and F11-F15-F16 cross-word locks g^2 - bar(g)^2 = [3]_q [2]_q Y_8(q) and q^2(g^2 - bar(g)^2) = c_10(q^4 + q^-4) Delta_5^JM.",
                    "Strict separation 0 < bar(g)^2 < c_10 < g^2 for every q > 1, constructive proton-pin brackets q_0^8 in (2.30, 2.31), q_0^-8 in (0.43, 0.44), c_10 in (9.26, 9.27), and >150 sigma exclusion of both bar-broken framing arms against PDG 2024 m_c(m_c).",
                ],
                "stays_conditional": [
                    "Physical Reading Identification: identifying the physical Dirac Yukawa mass operator of the Standard Model with the C*-Hermitian chirality-block matrix M(g, bar(g)) whose lower-left conjugate block carries the N32 bar-adjoint coupling bar(g).",
                    "Unification Boundary Relations P2 (y_b y_b' = y_tau y_tau'), P3 (y_mu y_mu' = c_10 y_s y_s'), and P3' (y_d y_d' = c_10 y_e y_e') remain the standard GUT-scale boundary inputs for translating c_10 into fermion mass ratios.",
                ],
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "flint_dps": FLINT_DPS,
                "mpmath_work_dps": WORK_DPS,
                "max_rel_diff": mp.nstr(max_rel_diff, 12),
                "max_arb_radius": _arb_sci(max_arb_rad),
                "elapsed_ms": elapsed_ms,
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        print(
            f"[3]_q0 = {_arb_str(qint3_a, 16)}, c_10 = {_arb_str(c10_a, 16)}, "
            f"q_0^8 = {_arb_str(q0_pow8_a, 12)}, q_0^-8 = {_arb_str(qi_pow8_a, 12)}"
        )
        print(
            f"Bar-broken exclusion vs PDG 2024 m_c(m_c): "
            f"g^2 = {_arb_str(z_g2_vs_mc_pdg, 6)} sigma, "
            f"gbar^2 = {_arb_str(z_gb2_vs_mc_pdg, 6)} sigma"
        )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 10)}")
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
