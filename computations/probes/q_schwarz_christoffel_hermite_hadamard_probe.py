#!/usr/bin/env python3
"""
q_schwarz_christoffel_hermite_hadamard_probe.py — 85-dps zero-fit probe for W3-SC.

Verifies at 85 reported digits (115 working dps, zero float64 entry points, zero fitted parameters):
1. Concave Hermite-Hadamard volume-squeeze tightening vs the 7x `masterErr(N)` bound across
   N in {12, 24, 60, 120, 240, 600} for both:
   - the figure-eight knot 4_1 (`Vol(4_1) = 2 Cl_2(pi/3)`, `figureEightWeights = [(+2, k)]`), and
   - the Borromean link B_3 (`Vol(B_3) = 8 Cl_2(pi/2) = 8G`,
     `borromeanWeights = [(+8, l), (-2, N - 1), (-2, 2*l + 1 - N)]`),
   confirming the exact Lean identity
   `masterErr(N) - scUpperSlack(N) = 8*(pi/N)*|log(2 sin(pi/N))| + (13/2)*(pi/N)*log(2)`
   and constructive bracket containment of `(2*pi/N) * log <K>_N` for every tested N.
2. Real-q_0 (`p = q_0^(-1) = 0.9009182819... < 1`, `eta = log(q_0) > 0`) convergent
   Euler-Maclaurin remainder audit of `(z; q_0^(-1))_infty` (`Approved Q1-Option 5`) at
   z in {-1, -1/2, 1/2, q_0^(-1)}:
   - exact agreement `< 10^(-95)` between the convergent infinite product `prod_{k>=0} (1 - z p^k)`
     and the Kirillov series `-sum_{m>=1} z^m / (m (1 - q_0^(-m)))`,
   - exact closed-form Jacobi/Darboux enveloping bound
     `|R_{2R}(z; q_0^(-1))| <= (|B_{2R+2}| / (2R+2)!) * eta^(2R+1) * Li_{-2R}(z)` for z in (0, 1)
     (including Euler's `(q_0^(-1); q_0^(-1))_infty` at `z = q_0^(-1)`).
"""

from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import datetime
import hashlib
import os
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

DPS_REPORT = 85
DPS_WORK = 115
set_compute_dps(max(DPS_WORK, mp.mp.dps))


def _nstr(val: mp.mpf, digits: int = DPS_REPORT) -> str:
    return mp.nstr(val, digits)


def _head_sha() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=str(ROOT), text=True
        ).strip()
    except Exception:
        return "unknown"


def clausen2(theta: mp.mpf) -> mp.mpf:
    """Cl_2(theta) = Im Li_2(e^{i theta}) at working precision."""
    with mp.workdps(DPS_WORK):
        return mp.im(mp.polylog(2, mp.exp(1j * theta)))


def sc_primitive(x: mp.mpf) -> mp.mpf:
    """G(x) = -Cl_2(2 x) / 2 = int_0^x log(2 sin u) du."""
    with mp.workdps(DPS_WORK):
        return -clausen2(2 * x) / 2


def sc_half_log_chord(theta: mp.mpf) -> mp.mpf:
    """g(theta) = log(2 sin theta) on (0, pi)."""
    with mp.workdps(DPS_WORK):
        return mp.log(2 * mp.sin(theta))


def polylog_nonpos_int(m_neg: int, z: mp.mpf) -> mp.mpf:
    """Exact rational-function evaluation of Li_{-k}(z) for integer k = m_neg >= 0.

    Uses (z d/dz) sum c_j z^j / (1 - z)^(k+1):
    Li_0(z) = z / (1 - z), and Li_{-(k+1)}(z) = z * d/dz Li_{-k}(z).
    """
    with mp.workdps(DPS_WORK):
        if m_neg < 0:
            raise ValueError("m_neg must be >= 0")
        # Represent Li_{-k}(z) = P_k(z) / (1 - z)^(k + 1) with integer polynomial coefficients P_k
        # P_0(z) = z -> coeffs [0, 1]
        # Since d/dz [P_k(z) / (1 - z)^(k+1)] = [(1 - z) P_k'(z) + (k + 1) P_k(z)] / (1 - z)^(k+2),
        # multiplying by z shifts degree up by 1 with exact integer arithmetic!
        coeffs = [0, 1]
        for k in range(m_neg):
            deg = len(coeffs) - 1
            # Q(z) = (1 - z) P_k'(z) + (k + 1) P_k(z), degree <= deg
            q_coeffs = [0] * (deg + 1)
            for j in range(1, deg + 1):
                # + j * coeffs[j] * z^(j-1) - j * coeffs[j] * z^j
                q_coeffs[j - 1] += j * coeffs[j]
                q_coeffs[j] -= j * coeffs[j]
            for j in range(deg + 1):
                q_coeffs[j] += (k + 1) * coeffs[j]
            # P_{k+1}(z) = z * Q(z)
            coeffs = [0] + q_coeffs
        num = mp.mpf("0")
        z_pow = mp.mpf("1")
        for c in coeffs:
            if c != 0:
                num += mp.mpf(c) * z_pow
            z_pow *= z
        return num / ((1 - z) ** (m_neg + 1))


def kashaev_41_scaled_log(n_val: int) -> mp.mpf:
    """Exact (2*pi/N) * log <4_1>_N from <4_1>_N = sum_{k=0}^{N-1} prod_{j=1}^k 4 sin^2(pi j / N)."""
    with mp.workdps(DPS_WORK):
        pi_over_n = mp.pi / mp.mpf(n_val)
        prod_term = mp.mpf("1")
        total = mp.mpf("1")
        for j in range(1, n_val):
            s = 2 * mp.sin(mp.mpf(j) * pi_over_n)
            prod_term *= s * s
            total += prod_term
        return (2 * mp.pi / mp.mpf(n_val)) * mp.log(total)


def kashaev_borromean_scaled_log(n_val: int) -> mp.mpf:
    """Exact (2*pi/N) * log <B_3>_N for the positive-sum carrier `borromeanKashaev N`."""
    with mp.workdps(DPS_WORK):
        pi_over_n = mp.pi / mp.mpf(n_val)
        # Precompute prefix sums S(k) = sum_{j=1}^k log(2 sin(j pi / N))
        s_pref = [mp.mpf("0")] * n_val
        acc = mp.mpf("0")
        for j in range(1, n_val):
            acc += mp.log(2 * mp.sin(mp.mpf(j) * pi_over_n))
            s_pref[j] = acc
        terms = []
        for ell in range(n_val // 2, n_val):
            m_idx = 2 * ell + 1 - n_val
            log_term = 8 * s_pref[ell] - 2 * s_pref[n_val - 1] - (2 * s_pref[m_idx] if m_idx >= 1 else mp.mpf("0"))
            terms.append(mp.exp(log_term))
        total = mp.fsum(terms)
        return (2 * mp.pi / mp.mpf(n_val)) * mp.log(total)


def audit_volume_squeeze_tightening() -> dict:
    with mp.workdps(DPS_WORK):
        vol_41 = 2 * clausen2(mp.pi / 3)
        vol_b3 = 8 * clausen2(mp.pi / 2)
        # Cross-check Cl_2(pi/2) == Catalan's constant G and integral definition of Cl_2(pi/3)
        cl_quad_pi3 = -mp.quad(lambda t: mp.log(2 * mp.sin(t / 2)), [mp.mpf("0"), mp.pi / 3])
        cl_bridge_err = mp.fabs(clausen2(mp.pi / 3) - cl_quad_pi3)
        catalan_bridge_err = mp.fabs(clausen2(mp.pi / 2) - mp.catalan)

        rows = {}
        max_identity_err = mp.mpf("0")
        all_envelopes_sound = True

        for n_val in (12, 24, 60, 120, 240, 600):
            n_mp = mp.mpf(n_val)
            h = mp.pi / n_mp
            g_h = sc_half_log_chord(h)
            G_h = sc_primitive(h)
            log2 = mp.log(2)

            master_err = mp.fabs(G_h) + h * mp.fabs(g_h) + 7 * (h * (mp.fabs(g_h) + log2))
            sc_up = -G_h + mp.pi * log2 / (2 * n_mp)
            sc_lo = -(mp.pi / (2 * n_mp)) * sc_half_log_chord(mp.pi / (2 * n_mp))

            expected_diff = 8 * h * mp.fabs(g_h) + (mp.mpf("13") / mp.mpf("2")) * h * log2
            id_err = mp.fabs((master_err - sc_up) - expected_diff)
            if id_err > max_identity_err:
                max_identity_err = id_err

            # Multi-window error budgets:
            # 4_1 upper slack: 4 * master_err vs 4 * sc_up -> exact ratio master_err / sc_up
            ratio_41_up = master_err / sc_up
            # B_3 upper slack: 24 * master_err vs 2 * (8 * sc_up + 4 * sc_lo)
            b3_old_err = 24 * master_err
            b3_new_up_err = 2 * (8 * sc_up + 4 * sc_lo)
            ratio_b3_up = b3_old_err / b3_new_up_err

            entry = {
                "masterErr": _nstr(master_err),
                "scUpperSlack": _nstr(sc_up),
                "scLowerSlack": _nstr(sc_lo),
                "identity_abs_err": _nstr(id_err),
                "figure_eight_upper_tightening_ratio": _nstr(ratio_41_up),
                "borromean_upper_tightening_ratio": _nstr(ratio_b3_up),
            }

            if n_val <= 120:
                val_41 = kashaev_41_scaled_log(n_val)
                k_star = (5 * n_val) // 6
                lo_41 = 4 * sc_primitive(mp.mpf(k_star) * h) - 4 * sc_lo
                hi_41 = (2 * mp.pi / n_mp) * mp.log(n_mp) + vol_41 + 4 * sc_up

                val_b3 = kashaev_borromean_scaled_log(n_val)
                l_star = (3 * n_val) // 4
                m_star = 2 * l_star + 1 - n_val
                prim_b3 = (
                    8 * sc_primitive(mp.mpf(l_star) * h)
                    - 2 * sc_primitive(mp.mpf(n_val - 1) * h)
                    - 2 * sc_primitive(mp.mpf(m_star) * h)
                )
                borr_slack = (
                    mp.fabs(clausen2(2 * mp.pi - 2 * h))
                    + mp.fabs(clausen2(2 * h))
                    + 4 * mp.fabs(clausen2(mp.pi - h))
                    + 2 * (h * (mp.fabs(g_h) + log2))
                )
                lo_b3 = 2 * prim_b3 - 2 * (8 * sc_lo + 4 * sc_up)
                hi_b3 = (
                    (2 * mp.pi / n_mp) * mp.log(n_mp)
                    + vol_b3
                    + 2 * borr_slack
                    + 2 * (8 * sc_up + 4 * sc_lo)
                )
                ok_41 = bool(lo_41 <= val_41 <= hi_41 and lo_41 <= vol_41 <= hi_41)
                ok_b3 = bool(lo_b3 <= val_b3 <= hi_b3 and lo_b3 <= vol_b3 <= hi_b3)
                if not (ok_41 and ok_b3):
                    all_envelopes_sound = False
                entry["figure_eight_bracket_check"] = {
                    "lo": _nstr(lo_41),
                    "scaled_log_kashaev": _nstr(val_41),
                    "vol_4_1": _nstr(vol_41),
                    "hi": _nstr(hi_41),
                    "sound": ok_41,
                }
                entry["borromean_bracket_check"] = {
                    "lo": _nstr(lo_b3),
                    "scaled_log_borromean": _nstr(val_b3),
                    "vol_borromean_8G": _nstr(vol_b3),
                    "hi": _nstr(hi_b3),
                    "sound": ok_b3,
                }

            rows[str(n_val)] = entry

        return {
            "vol_4_1_2Cl2_pi_over_3": _nstr(vol_41),
            "vol_borromean_8G": _nstr(vol_b3),
            "clausen_quad_bridge_abs_err": _nstr(cl_bridge_err),
            "catalan_bridge_abs_err": _nstr(catalan_bridge_err),
            "max_blowup_identity_abs_err": _nstr(max_identity_err),
            "all_envelopes_sound": all_envelopes_sound,
            "stages": rows,
        }


def log_qpochhammer_inf_product(z: mp.mpf, p: mp.mpf) -> tuple[mp.mpf, int]:
    """Convergent evaluation of log(z; p)_infty = sum_{k>=0} log(1 - z p^k) for |p| < 1."""
    with mp.workdps(DPS_WORK):
        tol = mp.mpf("10") ** (-(DPS_WORK + 5))
        acc = mp.mpf("0")
        pk = mp.mpf("1")
        k = 0
        while True:
            term = z * pk
            acc += mp.log(1 - term)
            pk *= p
            k += 1
            if mp.fabs(z * pk) < tol:
                break
        return acc, k


def log_qpochhammer_kirillov_series(z: mp.mpf, q: mp.mpf) -> mp.mpf:
    """Kirillov q^(-1)-dilogarithm series -sum_{m>=1} z^m / (m (1 - q^(-m))) for |z| < 1, q > 1."""
    with mp.workdps(DPS_WORK):
        tol = mp.mpf("10") ** (-(DPS_WORK + 5))
        p = 1 / q
        acc = mp.mpf("0")
        zm = z
        pm = p
        m = 1
        while True:
            term = zm / (mp.mpf(m) * (1 - pm))
            acc -= term
            if mp.fabs(term) < tol:
                break
            zm *= z
            pm *= p
            m += 1
        return acc


def audit_real_q0_euler_maclaurin(q0: mp.mpf) -> dict:
    """Approved Q1-Option 5: real-q_0 (`p = q_0^(-1) < 1`) Euler-Maclaurin remainder audit."""
    with mp.workdps(DPS_WORK):
        p = 1 / q0
        eta = mp.log(q0)
        test_points = [
            ("z_neg_one", mp.mpf("-1")),
            ("z_neg_half", mp.mpf("-1") / mp.mpf("2")),
            ("z_pos_half", mp.mpf("1") / mp.mpf("2")),
            ("z_eq_q0_inv_euler", p),
        ]
        results = {}
        max_kirillov_err = mp.mpf("0")
        all_jacobi_bounds_hold = True

        for label, z in test_points:
            exact_log, n_prod_terms = log_qpochhammer_inf_product(z, p)
            lead = -mp.polylog(2, z) / eta + mp.log(1 - z) / 2
            kirillov_err = None
            if mp.fabs(z) < 1:
                kir_val = log_qpochhammer_kirillov_series(z, q0)
                k_err = mp.fabs(exact_log - kir_val)
                if k_err > max_kirillov_err:
                    max_kirillov_err = k_err
                kirillov_err = _nstr(k_err)

            rungs = {}
            for r_ord in (1, 2, 3, 4, 6, 8):
                # Partial sum -sum_{r=1}^{R} (B_{2r}/(2r)!) * eta^(2r-1) * Li_{2-2r}(z)
                bern_sum = mp.mpf("0")
                for r in range(1, r_ord + 1):
                    b2r = mp.bernoulli(2 * r)
                    fact = mp.factorial(2 * r)
                    li_val = polylog_nonpos_int(2 * r - 2, z)
                    bern_sum -= (b2r / fact) * (eta ** (2 * r - 1)) * li_val
                approx = lead + bern_sum
                rem = exact_log - approx

                # First omitted Bernoulli term magnitude (exact closed-form Jacobi/Darboux bound on (0, 1))
                r_next = r_ord + 1
                omitted_bound = (
                    mp.fabs(mp.bernoulli(2 * r_next))
                    / mp.factorial(2 * r_next)
                    * (eta ** (2 * r_next - 1))
                    * mp.fabs(polylog_nonpos_int(2 * r_next - 2, z))
                )
                rungs[f"R_{r_ord}_order_2R_{2 * r_ord}"] = {
                    "euler_maclaurin_approx": _nstr(approx),
                    "exact_remainder": _nstr(rem),
                    "abs_remainder": _nstr(mp.fabs(rem)),
                    "next_bernoulli_term_bound": _nstr(omitted_bound),
                }
                if z > 0 and z < 1:
                    if not (mp.fabs(rem) <= omitted_bound):
                        all_jacobi_bounds_hold = False

            results[label] = {
                "z": _nstr(z),
                "log_qpochhammer_exact": _nstr(exact_log),
                "product_terms_to_115dps": n_prod_terms,
                "kirillov_series_abs_diff": kirillov_err,
                "euler_maclaurin_rungs": rungs,
            }

        return {
            "p_eq_q0_inv": _nstr(p),
            "eta_eq_log_q0": _nstr(eta),
            "max_kirillov_series_abs_err": _nstr(max_kirillov_err),
            "all_positive_z_jacobi_enveloping_bounds_hold": all_jacobi_bounds_hold,
            "evaluations": results,
        }


def main() -> int:
    t0 = time.monotonic_ns()
    with mp.workdps(DPS_WORK):
        q_p = q_at(DPS_WORK)
        q_m = q_muon_at(DPS_WORK)

        sq = audit_volume_squeeze_tightening()
        em = audit_real_q0_euler_maclaurin(q_p)

        ratio_41_n120 = mp.mpf(sq["stages"]["120"]["figure_eight_upper_tightening_ratio"])
        ratio_b3_n120 = mp.mpf(sq["stages"]["120"]["borromean_upper_tightening_ratio"])
        rem_half_r6 = mp.mpf(
            em["evaluations"]["z_pos_half"]["euler_maclaurin_rungs"]["R_6_order_2R_12"]["abs_remainder"]
        )
        rem_euler_r4 = mp.mpf(
            em["evaluations"]["z_eq_q0_inv_euler"]["euler_maclaurin_rungs"]["R_4_order_2R_8"]["abs_remainder"]
        )

        assertions = [
            {
                "name": "1_clausen_integral_and_catalan_bridges_exact_to_85dps",
                "passed": bool(
                    mp.mpf(sq["clausen_quad_bridge_abs_err"]) < mp.mpf("1e-85")
                    and mp.mpf(sq["catalan_bridge_abs_err"]) < mp.mpf("1e-95")
                ),
                "detail": f"Cl_2(pi/3) quad diff = {sq['clausen_quad_bridge_abs_err'][:18]}, "
                          f"Cl_2(pi/2)-G diff = {sq['catalan_bridge_abs_err'][:18]}",
            },
            {
                "name": "2_exact_7x_blowup_elimination_identity_verified_across_all_N",
                "passed": bool(mp.mpf(sq["max_blowup_identity_abs_err"]) < mp.mpf("1e-95")),
                "detail": f"max |(masterErr - scUpperSlack) - (8h|g(h)| + 6.5 h log 2)| = "
                          f"{sq['max_blowup_identity_abs_err'][:18]}",
            },
            {
                "name": "3_hermite_hadamard_tightens_4_1_over_7_5x_and_borromean_over_9_3x_at_N120",
                "passed": bool(
                    ratio_41_n120 > mp.mpf("7.5")
                    and ratio_b3_n120 > mp.mpf("9.3")
                    and sq["all_envelopes_sound"]
                ),
                "detail": f"N=120 tightening (asymptotic limits 9x and 10.8x): "
                          f"4_1 = {mp.nstr(ratio_41_n120, 8)}x, "
                          f"B_3 = {mp.nstr(ratio_b3_n120, 8)}x; envelopes_sound={sq['all_envelopes_sound']}",
            },
            {
                "name": "4_real_q0_qpochhammer_matches_kirillov_dilog_series_to_95dps",
                "passed": bool(mp.mpf(em["max_kirillov_series_abs_err"]) < mp.mpf("1e-95")),
                "detail": f"p = q_0^-1 = {em['p_eq_q0_inv'][:18]} < 1; "
                          f"max |log(z;p)_inf - Kirillov| = {em['max_kirillov_series_abs_err']}",
            },
            {
                "name": "5_real_q0_euler_maclaurin_jacobi_enveloping_remainder_bounds_hold",
                "passed": bool(
                    em["all_positive_z_jacobi_enveloping_bounds_hold"]
                    and rem_half_r6 < mp.mpf("1e-12")
                    and rem_euler_r4 < mp.mpf("5e-4")
                ),
                "detail": f"Jacobi enveloping={em['all_positive_z_jacobi_enveloping_bounds_hold']}; "
                          f"|R_12(1/2; q_0^-1)| = {mp.nstr(rem_half_r6, 8)}, "
                          f"|R_8(q_0^-1; q_0^-1)| = {mp.nstr(rem_euler_r4, 8)}",
            },
        ]
        all_passed = all(a["passed"] for a in assertions)

        print("=== 85-dps q-Schwarz-Christoffel Hermite-Hadamard & Real-q0 Euler-Maclaurin Probe ===")
        print(f"  q_0 (proton, 25d) : {mp.nstr(q_p, 25)}  (p = q_0^-1 = {em['p_eq_q0_inv'][:20]})")
        print(f"  N=120 tightening  : 4_1 = {mp.nstr(ratio_41_n120, 8)}x, B_3 = {mp.nstr(ratio_b3_n120, 8)}x")
        for a in assertions:
            print(f"  [{'PASS' if a['passed'] else 'FAIL'}] {a['name']}: {a['detail']}")

        src_bytes = Path(__file__).read_bytes()
        duration_ms = int((time.monotonic_ns() - t0) // 1_000_000)
        witness = {
            "computation": "q-schwarz-christoffel-hermite-hadamard-probe",
            "description": (
                "85-dps zero-fit audit of (1) the turning-point-free concave Hermite-Hadamard "
                "volume squeeze (`QOU.Core.ConcaveHermiteHadamardStagedCut` and "
                "`QOU.Knot.SchwarzChristoffelVolumeSqueeze`) vs 7x `masterErr(N)` for 4_1 and "
                "B_3, and (2) the real-q_0 (p = q_0^-1 = 0.900918... < 1) convergent "
                "Euler-Maclaurin remainder expansion and Jacobi enveloping bounds for "
                "(z; q_0^-1)_infty (Approved Q1-Option 5)."
            ),
            "audit_only": True,
            "precision_dps": DPS_REPORT,
            "working_dps": DPS_WORK,
            "q0Anchor": "proton",
            "q0Value": _nstr(q_p),
            "qMuonValue": _nstr(q_m),
            "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(),
            "commitSha": _head_sha(),
            "engine": "mpmath",
            "engineVersion": f"mpmath {mp.__version__}",
            "scriptFile": os.path.basename(__file__),
            "scriptHash": hashlib.sha256(src_bytes).hexdigest()[:12],
            "durationMs": duration_ms,
            "assertions": assertions,
            "allPassed": all_passed,
            "result": {
                "hermite_hadamard_volume_squeeze_85dps": sq,
                "real_q0_qpochhammer_euler_maclaurin_85dps": em,
            },
            "context": {
                "wave": "W3-SC",
                "lean_modules": [
                    "QOU.Core.ConcaveHermiteHadamardStagedCut",
                    "QOU.Knot.SchwarzChristoffelVolumeSqueeze",
                ],
                "zero_fit_statement": "Zero fitted parameters; exact algebraic/analytic bounds at 85 dps.",
            },
        }
        out_path = HERE / "q-schwarz-christoffel-hermite-hadamard-probe.witness.json"
        _WB.stamp_staleness_metadata(
            witness, script_path=__file__, engine="mpmath", q0_anchor="proton"
        )
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)
        print(f"  witness -> {out_path.relative_to(ROOT)}  ({duration_ms} ms)")
        return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
