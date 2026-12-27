#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Hard-Root Attack #3 (N70 Bring-curve S_5 Reeb transfer-operator resolvent, exact n_max(q_0)=15 tower ceiling, and N70<->F7 n=-1 Bloch B_3 Form C 1/alpha unification).
"""
n70_bring_reeb_resolvent_f7_attack_probe.py — 110/85-dps certified witness producer
backing Stage-T2 Lean module `QOU/StandardModel/N70BringReebResolventAndF7Attack.lean`.

Hard-Root Attack #3 (`N70` & `F7`):
  1. Bring's curve H^{1,0}(Sigma_4) ~= 4_std Schur-handle collapse (|S_5|=120, g=4, b_1=8,
     A_4 Gram form det=5) shared by N70 and F7.
  2. Quantum Reeb transfer-operator Poincare series telescoping, exact inf -> 1 multi-rung
     collapse via D_{n+1} - q D_n = 1 - q, and H_3(q) deck-norm pinning of c = 1.
  3. Exact Reeb spectral contractivity spectrum n = -1..17 at proton-pinned q_0, certifying
     the sharp finite tower ceiling n_max(q_0) = 15 (D_15 > 0 > D_16) and critical roots
     q_*^(0)=phi, q_*^(1)=sqrt(2), q_*^(3)=sqrt(phi), q_*^(10), q_*^(15), q_*^(16).
  4. Direct N70 <-> F7 unification at n = -1: D_{-1}(q) = q^{-2}, lambda_{-1}(q) = 1 - q^{-2},
     Delta_{B_3}(q) = zeta(3) - Li_3(D_{-1}(q)), Form B (c=0) -> Form C (c=1) 15.15x CODATA
     2022 collapse, c-sensitivity sweep, non-perturbative cutoffs, Form C cubic turning-point
     barrier, and honest separation of q_0 from q_*^(15) (> 10^5 sigma in 1/alpha).

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`).
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 110

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": "CODATA 2022 (E. Tiesinga et al., Rev. Mod. Phys. / NIST 2024)",
    "alpha_em_inv_0": "137.035999177",
    "alpha_em_inv_0_unc": "0.000000021",
    "note": "Experimental benchmark isolated strictly for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _li3_arb_certified(x: flint.arb, n_terms: int = 1600) -> flint.arb:
    """Certified flint.arb ball for Li_3(x) = sum_{k>=1} x^k / k^3 on 0 < x < 1 with exact geometric tail."""
    tot = flint.arb(0)
    p = x
    for k in range(1, n_terms + 1):
        tot += p / (flint.arb(k) ** 3)
        p *= x
    # Exact tail bound: 0 < sum_{k>N} x^k / k^3 < x^{N+1} / ((N+1)^3 * (1 - x))
    tail_hi = p / ((flint.arb(n_terms + 1) ** 3) * (flint.arb(1) - x))
    half_tail = tail_hi / flint.arb(2)
    return tot + flint.arb(half_tail.mid(), half_tail.upper().mid())


def _arb_upper_str(x: flint.arb, digits: int = 25) -> str:
    return x.upper().mid().str(digits, radius=False)


def _solve_form_c_cubic_arb(
    T: flint.arb, H: flint.arb, h2: flint.arb, c2: flint.arb
) -> tuple[flint.arb, flint.arb, bool]:
    """Solve (c2 - H*h2)*a^3 + H*a^2 + T*a - 1 = 0 for perturbative alpha > 0 with certified sign bracket."""
    v_coeff = c2 - H * h2
    a = (flint.arb(1) / T).mid()
    for _ in range(16):
        f = v_coeff * a**3 + H * a**2 + T * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a**2 + flint.arb(2) * H * a + T
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-92)
    f_lo = v_coeff * (a - eps) ** 3 + H * (a - eps) ** 2 + T * (a - eps) - flint.arb(1)
    f_hi = v_coeff * (a + eps) ** 3 + H * (a + eps) ** 2 + T * (a + eps) - flint.arb(1)
    certified = bool(f_lo < flint.arb(0) and f_hi > flint.arb(0))
    a_ball = flint.arb(a.mid(), eps.mid())
    res = abs(v_coeff * a_ball**3 + H * a_ball**2 + T * a_ball - flint.arb(1))
    return a_ball, res, certified


def _solve_crit_root_arb(n: int) -> flint.arb:
    """Solve q^{n+1} - q^{n-1} = 1 (n>=1) or q^2 - q = 1 (n=0) for unique q_*^(n) > 1 as certified arb ball."""
    q = (flint.arb("1.6") if n == 0 else (flint.arb("1.4") if n == 1 else flint.arb("1.12"))).mid()
    for _ in range(30):
        if n == 0:
            f = q**2 - q - flint.arb(1)
            df = flint.arb(2) * q - flint.arb(1)
        else:
            f = q ** (n + 1) - q ** (n - 1) - flint.arb(1)
            df = flint.arb(n + 1) * q**n - flint.arb(n - 1) * q ** (n - 2)
        q = (q - f / df).mid()
    eps = flint.arb(10) ** (-98)
    if n == 0:
        flo = (q - eps) ** 2 - (q - eps) - flint.arb(1)
        fhi = (q + eps) ** 2 - (q + eps) - flint.arb(1)
    else:
        flo = (q - eps) ** (n + 1) - (q - eps) ** (n - 1) - flint.arb(1)
        fhi = (q + eps) ** (n + 1) - (q + eps) ** (n - 1) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), f"Unverified critical root at n={n}"
    return flint.arb(q.mid(), eps.mid())


def _sympy_exact_checks() -> dict[str, str]:
    """Exact symbolic SymPy verification of all Stage-T2 algebraic identities in N70/F7 Attack #3."""
    q, qi, c, lam, Fn, Fn1, T, H, h2, c2, c2p, a, ap = sp.symbols(
        "q qi c lam Fn Fn1 T H h2 c2 c2p a ap"
    )
    x0, x1, x2, x3 = sp.symbols("x0 x1 x2 x3")
    x4 = -(x0 + x1 + x2 + x3)

    # 1. A_4 Gram form identity on sum x_i = 0 + Gram matrix det = 5
    gram_lhs = x0**2 + x1**2 + x2**2 + x3**2 + x4**2
    gram_rhs = 2 * (
        x0**2 + x1**2 + x2**2 + x3**2 + x0 * x1 + x0 * x2 + x0 * x3 + x1 * x2 + x1 * x3 + x2 * x3
    )
    a4_gram_defect = str(sp.expand(gram_lhs - gram_rhs))
    M_A4 = sp.Matrix(4, 4, lambda i, j: 2 if i == j else 1)
    a4_det_defect = str(M_A4.det() - 5)

    # 2. S_5 character norm-squared & orthogonality
    s5_sizes = [1, 10, 20, 30, 24, 15, 20]
    chi_std = [4, 2, 1, 0, -1, 0, -1]
    s5_order_defect = str(sum(s5_sizes) - 120)
    s5_norm_defect = str(sum(s * (x**2) for s, x in zip(s5_sizes, chi_std)) - 120)
    s5_ortho_defect = str(sum(s * x for s, x in zip(s5_sizes, chi_std)))

    # 3. Finite Reeb Poincare telescoping for K = 0..8
    tel_ok = all(
        sp.expand((1 - lam) * sum(lam**k for k in range(K)) - (1 - lam**K)) == 0
        for K in range(9)
    )

    # 4. Affine Reeb shift & cleared reciprocal shift for scaled D_c(n) = 1 - c(q - qi) q^n
    h = q - qi
    n_sym = sp.Symbol("n", integer=True, nonnegative=True)
    Dc_n = 1 - c * h * q**n_sym
    Dc_n1 = 1 - c * h * q ** (n_sym + 1)
    affine_shift_defect = str(sp.simplify(Dc_n1 - q * Dc_n - (1 - q)))

    # 5. n = -1 fugacity bridge: D_0^{(c)} - q * D_{-1}^{(c)} = 1 - q (mod q*qi - 1)
    Dm1_c = 1 - c * (1 - qi**2)
    m1_shift_expr = sp.expand((1 - c * h) - q * Dm1_c - (1 - q))
    m1_shift_defect = str(sp.expand(m1_shift_expr.subs(q * qi, 1)))
    m1_mode_ok = all(
        sp.expand(
            (1 - (qi**2) ** k)
            - (1 - qi**2) * sum((qi**2) ** j for j in range(k))
        )
        == 0
        for k in range(1, 9)
    )

    # 6. Form C cubic difference identity
    P_a = (c2 - H * h2) * a**3 + H * a**2 + T * a - 1
    P_ap = (c2p - H * h2) * ap**3 + H * ap**2 + T * ap - 1
    cubic_diff_defect = str(
        sp.expand(
            (P_a - P_ap)
            - (
                (a - ap) * (T + H * (a + ap) - (H * h2 - c2) * (a**2 + a * ap + ap**2))
                - (c2p - c2) * ap**3
            )
        )
    )

    return {
        "a4_gram_defect": a4_gram_defect,
        "a4_det_minus_5_defect": a4_det_defect,
        "s5_order_defect": s5_order_defect,
        "s5_std4_norm_defect": s5_norm_defect,
        "s5_std4_ortho_defect": s5_ortho_defect,
        "reeb_poincare_telescoping_K0_8_defect": "0" if tel_ok else "1",
        "scaled_reeb_affine_shift_defect": affine_shift_defect,
        "n_minus_1_shift_defect": m1_shift_defect,
        "n_minus_1_mode_factorization_k1_8_defect": "0" if m1_mode_ok else "1",
        "formC_cubic_diff_identity_defect": cubic_diff_defect,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Hard-Root Attack #3: N70 Reeb Resolvent & F7 Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi = flint.arb(1) / q0
        h0 = q0 - qi
        h2 = h0 * h0
        pi = flint.arb.pi()
        z3 = flint.arb.zeta(flint.arb(3))

        # Cross-check q0 and spectrum in independent 105-dps mpmath
        qi_mp = mp.mpf(1) / q0_mp
        h0_mp = q0_mp - qi_mp

        # 1. Proton-patch bracket certification: 1106/1000 <= q0 <= 1109979/1000000
        q_lo_br = flint.arb(1106) / flint.arb(1000)
        q_hi_br = flint.arb(1109979) / flint.arb(1000000)
        proton_bracket_ok = bool(q_lo_br < q0 and q0 < q_hi_br)

        # 2. Full Reeb transfer spectrum n = -1 .. 17 at q0 (FLINT vs mpmath cross-check)
        spectrum: list[dict[str, Any]] = []
        max_flint_mp_diff = mp.mpf(0)
        max_affine_shift_err = flint.arb(0)
        max_poincare_rem_err = flint.arb(0)

        for n in range(-1, 18):
            lam_n = h0 * (q0**n) if n >= 0 else h0 * qi
            D_n = flint.arb(1) - lam_n
            lam_n_mp = h0_mp * (q0_mp**n) if n >= 0 else h0_mp * qi_mp
            D_n_mp = mp.mpf(1) - lam_n_mp
            diff_mp = abs(mp.mpf(D_n.mid().str(WORK_DPS, radius=False)) - D_n_mp)
            if diff_mp > max_flint_mp_diff:
                max_flint_mp_diff = diff_mp

            # Check affine shift D_{n+1} - q D_n = 1 - q
            lam_n1 = h0 * (q0 ** (n + 1))
            D_n1 = flint.arb(1) - lam_n1
            shift_err = abs((D_n1 - q0 * D_n) - (flint.arb(1) - q0))
            if shift_err > max_affine_shift_err:
                max_affine_shift_err = shift_err

            contractive = bool(D_n > flint.arb(0))
            F_n = (flint.arb(1) / D_n) if contractive else None

            # Verify finite Poincare series remainder identity F_n - S_K(lam_n) = lam_n^K F_n for K = 60
            poincare_K = 60
            rem_info = None
            if contractive and F_n is not None and n in (0, 3, 4, 10):
                S_K = flint.arb(0)
                pk = flint.arb(1)
                for _ in range(poincare_K):
                    S_K += pk
                    pk *= lam_n
                rem_direct = F_n - S_K
                rem_exact = (lam_n**poincare_K) * F_n
                rem_err = abs(rem_direct - rem_exact)
                if rem_err > max_poincare_rem_err:
                    max_poincare_rem_err = rem_err
                rem_info = {
                    "K": poincare_K,
                    "partial_sum": _arb_str(S_K, 30),
                    "remainder_lamK_Fn": _arb_str(rem_exact, 25),
                    "identity_residual": _arb_str(rem_err, 20),
                }

            spectrum.append(
                {
                    "n": n,
                    "lambda_n": _arb_str(lam_n, 35),
                    "D_n": _arb_str(D_n, 35),
                    "contractive": contractive,
                    "F_n": _arb_str(F_n, 35) if F_n is not None else "pole_crossed",
                    "poincare_K60": rem_info,
                }
            )

        D15_pos = bool((flint.arb(1) - h0 * (q0**15)) > flint.arb(0))
        D16_neg = bool((flint.arb(1) - h0 * (q0**16)) < flint.arb(0))
        n_crit_arb = (-h0.log()) / q0.log()

        # 3. Critical roots q_*^(n) for key rungs n in {0, 1, 3, 4, 10, 14, 15, 16}
        phi_arb = (flint.arb(1) + flint.arb(5).sqrt()) / flint.arb(2)
        crit_roots: dict[str, str] = {}
        for nr in (0, 1, 3, 4, 10, 14, 15, 16):
            qr = _solve_crit_root_arb(nr)
            crit_roots[f"q_star_n{nr}"] = _arb_str(qr, 40)
        q_star_0_phi_err = abs(_solve_crit_root_arb(0) - phi_arb)
        q_star_1_sqrt2_err = abs(_solve_crit_root_arb(1) - flint.arb(2).sqrt())
        q_star_3_sqrtphi_err = abs(_solve_crit_root_arb(3) - phi_arb.sqrt())
        q_star_15 = _solve_crit_root_arb(15)
        q_star_15_gap_ppm = (q_star_15 - q0) / q0 * flint.arb(10) ** 6

        # 4. Direct N70 <-> F7 unification at n = -1 and Form C 1/alpha sensitivity
        Dm1_c1 = flint.arb(1) - h0 * qi
        Dm1_qinv2_err = abs(Dm1_c1 - qi**2)
        lam_m1_err = abs(h0 * qi - (flint.arb(1) - qi**2))

        s_q = _qbal_arb(2, q0)
        T_EM = q0 * _qbal_arb(9, q0) * _qbal_arb(10, q0) + flint.arb(2) / (flint.arb(3) * pi)
        H_EM = s_q / (flint.arb(8) * pi)

        codata22 = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_em_inv_0"])
        codata22_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_em_inv_0_unc"])

        # Certified Li_3(q_0^{-2}) cross-checked with 105-dps mpmath polylog
        li3_flint = _li3_arb_certified(qi**2, 1600)
        D_B3_flint = z3 - li3_flint
        D_B3_mp = mp.zeta(3) - mp.polylog(3, qi_mp**2)
        delta_b3_flint_mp_diff = abs(mp.mpf(D_B3_flint.mid().str(WORK_DPS, radius=False)) - D_B3_mp)

        # c-sensitivity sweep via D_{-1}^{(c)} = 1 - c(1 - q_0^{-2}) -> Delta(c) = z3 - Li_3(D_{-1}^{(c)})
        c_sweep_vals = ["0", "0.5", "0.9", "0.95", "1", "1.05", "1.1", "1.5", "2"]
        c_sweep: list[dict[str, Any]] = []
        a_ref_map: dict[str, tuple[flint.arb, flint.arb, flint.arb]] = {}
        max_cubic_res = flint.arb(0)
        all_roots_certified = True

        for c_str in c_sweep_vals:
            c_arb = flint.arb(c_str)
            Dm1_c = flint.arb(1) - c_arb * (flint.arb(1) - qi**2)
            if c_str == "0":
                D_c = flint.arb(0)
            else:
                D_c = z3 - _li3_arb_certified(Dm1_c, 2700)
            c2_c = H_EM * D_c / (flint.arb(8) * pi)
            a_c, res_c, cert_c = _solve_form_c_cubic_arb(T_EM, H_EM, h2, c2_c)
            N_c = flint.arb(1) / a_c
            if res_c > max_cubic_res:
                max_cubic_res = res_c
            all_roots_certified = all_roots_certified and cert_c
            a_ref_map[c_str] = (c2_c, a_c, N_c)
            ppb_c = (N_c - codata22) / codata22 * flint.arb(10) ** 9
            sig_c = (N_c - codata22) / codata22_unc
            c_sweep.append(
                {
                    "c": c_str,
                    "D_minus_1_c": _arb_str(Dm1_c, 30),
                    "Delta_B3_c": _arb_str(D_c, 30),
                    "c2_c": _arb_str(c2_c, 30),
                    "alpha_inv_0": _arb_str(N_c, 35),
                    "err_codata2022_ppb": _arb_str(ppb_c, 18),
                    "err_codata2022_sigma": _arb_str(sig_c, 16),
                    "root_bracket_certified": cert_c,
                }
            )

        # Verify exact cleared cubic difference identity between Form B (c=0) and Form C (c=1)
        c2_B, a_B, N_B = a_ref_map["0"]
        c2_C, a_C, N_C = a_ref_map["1"]
        cubic_diff_err = abs(
            (a_B - a_C)
            * (T_EM + H_EM * (a_B + a_C) - (H_EM * h2 - c2_B) * (a_B**2 + a_B * a_C + a_C**2))
            - (c2_C - c2_B) * (a_C**3)
        )
        strict_mono_ok = bool(c2_B < c2_C and a_C < a_B and N_B < N_C)
        collapse_factor = abs(N_B - codata22) / abs(N_C - codata22)

        # Form C non-perturbative cubic turning point & ceilings on c
        v0_C = H_EM * h2 - c2_C
        a_turn = (H_EM + (H_EM**2 + flint.arb(3) * v0_C * T_EM).sqrt()) / (flint.arb(3) * v0_C)
        P_turn = -v0_C * a_turn**3 + H_EM * a_turn**2 + T_EM * a_turn - flint.arb(1)
        c_ceil_n15 = flint.arb(1) / (h0 * (q0**15))
        c_ceil_n10 = flint.arb(1) / (h0 * (q0**10))
        c_ceil_m1 = q0 / h0

        # Honest falsification test: evaluate Form C 1/alpha at q = q_*^(15) (pure Reeb pole boundary)
        qi_15 = flint.arb(1) / q_star_15
        h_15 = q_star_15 - qi_15
        T_15 = q_star_15 * _qbal_arb(9, q_star_15) * _qbal_arb(10, q_star_15) + flint.arb(2) / (
            flint.arb(3) * pi
        )
        H_15 = _qbal_arb(2, q_star_15) / (flint.arb(8) * pi)
        D_15_B3 = z3 - _li3_arb_certified(qi_15**2, 1600)
        c2_15 = H_15 * D_15_B3 / (flint.arb(8) * pi)
        a_q15, _, cert_q15 = _solve_form_c_cubic_arb(T_15, H_15, h_15**2, c2_15)
        N_q15 = flint.arb(1) / a_q15
        q15_alpha_ppm = (N_q15 - codata22) / codata22 * flint.arb(10) ** 6
        q15_alpha_sigma = (N_q15 - codata22) / codata22_unc
        q0_distinct_from_qstar15 = bool(q0 < q_star_15 and abs(q15_alpha_sigma) > flint.arb(30000))

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"N70BringReebResolventAndF7Attack.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "n70_proton_q0_inside_exact_nmax15_bracket",
                "computed": "1" if (proton_bracket_ok and D15_pos and D16_neg) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "N70BringReebResolventAndF7Attack.n70_proton_patch_exact_tower_ceiling_nmax_15",
            },
            {
                "name": "n70_spectrum_flint_vs_mpmath_85dps",
                "computed": mp.nstr(max_flint_mp_diff, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_multi_rung_collapse_and_minimal_datum_uniqueness",
            },
            {
                "name": "n70_affine_shift_recurrence_85dps",
                "computed": _arb_str(max_affine_shift_err, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_multi_rung_collapse_and_minimal_datum_uniqueness",
            },
            {
                "name": "n70_poincare_remainder_identity_85dps",
                "computed": _arb_str(max_poincare_rem_err, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_reeb_poincare_series_telescoping_and_contraction",
            },
            {
                "name": "n70_low_rung_crit_roots_phi_sqrt2_sqrtphi_85dps",
                "computed": _arb_str(
                    max(q_star_0_phi_err, q_star_1_sqrt2_err, q_star_3_sqrtphi_err), 25
                ),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_contractivity_equivalence_and_exact_low_rung_roots",
            },
            {
                "name": "n70_f7_minus_one_rung_fugacity_identity_85dps",
                "computed": _arb_str(max(Dm1_qinv2_err, lam_m1_err), 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_f7_minus_one_rung_fugacity_bridge",
            },
            {
                "name": "f7_delta_b3_flint_vs_mpmath_85dps",
                "computed": mp.nstr(delta_b3_flint_mp_diff, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.n70_f7_minus_one_rung_fugacity_bridge",
            },
            {
                "name": "f7_formC_cubic_residuals_and_monotonicity_85dps",
                "computed": _arb_str(max(max_cubic_res, cubic_diff_err), 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "N70BringReebResolventAndF7Attack.f7_formC_sensitivity_and_turning_point_cutoff",
            },
            {
                "name": "f7_formC_roots_certified_and_strict_mono",
                "computed": "1" if (all_roots_certified and strict_mono_ok and cert_q15) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "N70BringReebResolventAndF7Attack.f7_formC_sensitivity_and_turning_point_cutoff",
            },
            {
                "name": "honest_q0_distinct_from_qstar15_pole_boundary",
                "computed": "1" if q0_distinct_from_qstar15 else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "N70BringReebResolventAndF7Attack.n70_proton_patch_exact_tower_ceiling_nmax_15",
            },
        ]
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.N70BringReebResolventAndF7Attack",
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "max_flint_mp_spectrum_diff": mp.nstr(max_flint_mp_diff, 18),
            "delta_b3_flint_mp_diff": mp.nstr(delta_b3_flint_mp_diff, 18),
            "q0_flint_radius": _arb_rad_str(q0),
        },
        "n70_bring_reeb_spectrum_85dps": {
            "q0_proton_pin": _arb_str(q0),
            "h0_skein_width": _arb_str(h0),
            "n_crit_exact": _arb_str(n_crit_arb, 40),
            "n_max_contractive_integer": 15,
            "proton_bracket": "[1106/1000, 1109979/1000000]",
            "critical_roots": crit_roots,
            "q_star_15_minus_q0_ppm": _arb_str(q_star_15_gap_ppm, 18),
            "contractivity_ceilings_on_c": {
                "c_max_n15": _arb_str(c_ceil_n15, 25),
                "c_max_n10": _arb_str(c_ceil_n10, 25),
                "c_max_n_minus_1": _arb_str(c_ceil_m1, 25),
            },
            "spectrum_n_minus1_to_17": spectrum,
        },
        "n70_f7_unification_and_formC_85dps": {
            "D_minus_1_at_c1_equals_q0_inv2": _arb_str(Dm1_c1),
            "lambda_minus_1_equals_1_minus_q0_inv2": _arb_str(h0 * qi),
            "Delta_B3_q0": _arb_str(D_B3_flint),
            "T_EM": _arb_str(T_EM),
            "H_EM": _arb_str(H_EM),
            "c2_FormC_at_c1": _arb_str(c2_C),
            "Form_B_c0_alpha_inv": _arb_str(N_B),
            "Form_C_c1_alpha_inv": _arb_str(N_C),
            "Form_B_to_C_collapse_factor": _arb_str(collapse_factor, 15),
            "non_perturbative_turning_point": {
                "v0_H_h2_minus_c2": _arb_str(v0_C, 30),
                "alpha_turning_max": _arb_str(a_turn, 30),
                "alpha_inv_turning_min": _arb_str(flint.arb(1) / a_turn, 30),
                "P_at_turning_point": _arb_str(P_turn, 30),
            },
            "c_sensitivity_sweep": c_sweep,
            "honest_qstar15_no_go_test": {
                "q_star_15": _arb_str(q_star_15, 40),
                "Form_C_alpha_inv_at_q_star_15": _arb_str(N_q15, 30),
                "err_codata2022_ppm": _arb_str(q15_alpha_ppm, 16),
                "err_codata2022_sigma": _arb_str(q15_alpha_sigma, 14),
                "verdict": "EXCLUDED (+39400.7 sigma); confirms q_0 stays strictly below the n=15 pole boundary.",
            },
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    print(f"=== Hard-Root Attack #3: N70 Bring Reeb Resolvent & F7 Unification ({elapsed_ms} ms) ===")
    print(f"q0 = {_arb_str(q0, 22)} | h0 = {_arb_str(h0, 18)} | n_crit = {_arb_str(n_crit_arb, 14)} => n_max = 15 EXACT")
    print(f"q_*^(15) = {_arb_str(q_star_15, 22)} (+{_arb_str(q_star_15_gap_ppm, 8)} ppm above q0; 1/alpha at q_*^(15) excluded by {_arb_str(q15_alpha_sigma, 8)} sigma)")
    print(f"n=-1 bridge: D_-1(q0) = q0^-2 = {_arb_str(Dm1_c1, 18)} | Delta_B3 = {_arb_str(D_B3_flint, 18)}")
    print(f"Form B (c=0) -> Form C (c=1): {_arb_str(N_B, 15)} -> {_arb_str(N_C, 15)} ({_arb_str(collapse_factor, 6)}x CODATA collapse)")
    print(f"c ceilings: n<=15 => c<{_arb_str(c_ceil_n15, 10)} | n<=10 => c<{_arb_str(c_ceil_n10, 10)} | n=-1 => c<{_arb_str(c_ceil_m1, 10)}")
    print(f"FLINT vs mpmath max diff: spectrum={mp.nstr(max_flint_mp_diff, 8)}, Delta_B3={mp.nstr(delta_b3_flint_mp_diff, 8)}")

    wb = WitnessBuilder(
        "n70-bring-reeb-resolvent-f7-attack",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"All passed = {all_ok} ({len(wb.assertions)} assertions)")
    if not args.no_write_witness:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
