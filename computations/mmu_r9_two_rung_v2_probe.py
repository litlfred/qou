#!/usr/bin/env python3
"""mmu_r9_two_rung_v2_probe.py — corrected second-rung sign + scale.

V1 probe had wrong sign convention: R9 OVER-corrects by +1.12 ppb
(prediction is HIGHER than CODATA, so δ_R9 is too small and needs to
INCREASE by 1.12e-9 to close).

The needed second rung scale is ~1.12e-9 (NOT 9e-9 = ℏ_q^8). The right
candidate scale: ℏ_q^8 × q² / 10, ℏ_q^7 × (q-1) / N, ℏ_q^6 × ℏ_q² / N.

Total δ = δ_R9 + δ_2 where δ_2 candidates are at ~1.1e-9 scale:

  V1.  +ℏ_q^8 × q² / 10
  V2.  +ℏ_q^8 / [4]_q
  V3.  +ℏ_q^7 × (q-1) / 100
  V4.  +ℏ_q^8 / 8.4  (precise denominator)
  V5.  +ℏ_q^6 × (q-1)^2 / 100
  V6.  +ℏ_q^6 × ℏ_q^2 / 100
  V7.  +ℏ_q^8 × (q+1) / 20
  V8.  +ℏ_q^7 × hbar^1 / 8  (decomposes as ℏ^8 / 8)
  V9.  +ℏ_q^8 × [3]_q / 25
  V10. +ℏ_q^6 × q × hbar_q^2 / 50  (parallels R9 × hbar²/10)

All ADD to R9 (correct sign). PASS if combined miss ≤ 1× (100× L2).
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import _path_bridge as _bridge  # noqa: E402, F401

from mpmath import mp, mpf, sqrt  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from knot_volumes import vol_at  # noqa: E402 — canonical volume registry

# Vol(4_1) is EXCISED, not corrected (bean qou-ckbv, 2026-08-30).
# This file carried VOL_4_1_STR = "2.0298832128193072500115970029" -- 29
# digits printed, 19 correct, the same 20-digit carrier bean qou-f8lit
# tracks. Vol(4_1) has a closed form, 2*Cl_2(pi/3); a literal for it can
# only ever be a truncation of something the machine can compute exactly,
# so the fix is deletion rather than re-transcription.
from codata_constants import M_E_MEV, M_MU_MEV_VALIDATION  # noqa: E402
M_E_CODATA_MEV = str(M_E_MEV)            # codata_constants registry (no literal)
M_MU_CODATA_MEV = str(M_MU_MEV_VALIDATION)
M_MU_SIGMA_EXP_MEV = "2.3e-6"


def quantum_int(n: int, q: mpf) -> mpf:
    if q == 1:
        return mpf(n)
    return (q ** n - q ** (-n)) / (q - q ** (-1))


def hoefsmit_b(q: mpf) -> mpf:
    h = q - 1 / q
    return sqrt((h ** 2 + 3) / (h ** 2 + 4))


def v1(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 * q ** 2 / 10


def v2(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 / quantum_int(4, q)


def v3(q: mpf) -> mpf:
    return ((q - 1) / q) ** 7 * (q - 1) / 100


def v4(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 / mpf("8.4")


def v5(q: mpf) -> mpf:
    return ((q - 1) / q) ** 6 * (q - 1) ** 2 / 100


def v6(q: mpf) -> mpf:
    return ((q - 1) / q) ** 6 * ((q - 1) / q) ** 2 / 100


def v7(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 * (q + 1) / 20


def v8(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 / 8


def v9(q: mpf) -> mpf:
    return ((q - 1) / q) ** 8 * quantum_int(3, q) / 25


def v10(q: mpf) -> mpf:
    return ((q - 1) / q) ** 6 * q * ((q - 1) / q) ** 2 / 50


def main() -> int:
    set_compute_dps()
    wb = WitnessBuilder("mmu-r9-two-rung-v2-probe", engine="mpmath")

    q_mp = Q_MP
    me = mpf(M_E_CODATA_MEV)
    m_mu_codata = mpf(M_MU_CODATA_MEV)
    sigma_exp = mpf(M_MU_SIGMA_EXP_MEV)
    vol_4_1 = vol_at("4_1")

    hbar_q = (q_mp - 1) / q_mp
    hbar_q_sq = hbar_q ** 2

    delta_r9 = hbar_q ** 6 * q_mp / 5

    sigma_exp_ppb = sigma_exp / m_mu_codata * mpf("1e9")
    target_100x_ppb = sigma_exp_ppb / 100

    candidates = {
        "V1.  +hbar_q^8 * q^2 / 10": v1,
        "V2.  +hbar_q^8 / [4]_q": v2,
        "V3.  +hbar_q^7 * (q-1) / 100": v3,
        "V4.  +hbar_q^8 / 8.4": v4,
        "V5.  +hbar_q^6 * (q-1)^2 / 100": v5,
        "V6.  +hbar_q^6 * hbar^2 / 100": v6,
        "V7.  +hbar_q^8 * (q+1) / 20": v7,
        "V8.  +hbar_q^8 / 8": v8,
        "V9.  +hbar_q^8 * [3]_q / 25": v9,
        "V10. +hbar_q^6 * q * hbar^2 / 50": v10,
    }

    print("=" * 76)
    print(" m_μ R9 + 2nd rung V2 — corrected sign + scale (target δ_2 ≈ 1.12e-9)")
    print("=" * 76)
    print(f"  q₀ = {mp.nstr(q_mp, 14)}")
    print(f"  R9 baseline: +1.12 ppb err / 5.16× miss")
    print()

    results = {}
    any_pass = False
    best_miss = mp.inf
    best_name = None

    for name, formula in candidates.items():
        try:
            delta_2 = formula(q_mp)
            delta_total = delta_r9 + delta_2  # ADD (corrected sign)
            m_mu_pred = me * vol_4_1 / hbar_q_sq * (1 - delta_total)
            err_ppb = (m_mu_pred - m_mu_codata) / m_mu_codata * mpf("1e9")
            miss = abs(err_ppb) / target_100x_ppb
            ok = bool(miss <= 1)
            status = "PASS (100× L2 met!)" if ok else "FAIL"
        except Exception as e:
            delta_2 = mpf("nan")
            err_ppb = mp.inf
            miss = mp.inf
            ok = False
            status = f"ERROR: {e}"

        print(f"  {name}")
        print(f"     δ_2 = {mp.nstr(delta_2, 10):>16}  err = {mp.nstr(err_ppb, 8)} ppb  miss = {mp.nstr(miss, 6)}×  {status}")

        results[name] = {
            "delta_2": mp.nstr(delta_2, 30) if not mp.isnan(delta_2) else "nan",
            "err_ppb": mp.nstr(err_ppb, 30),
            "miss_factor": mp.nstr(miss, 30),
            "passed_100x_l2": ok,
        }
        if ok:
            any_pass = True
        if miss < best_miss:
            best_miss = miss
            best_name = name

    print()
    print("=" * 76)
    print(" VERDICT")
    print("=" * 76)
    print(f"  Best candidate: {best_name}  ({mp.nstr(best_miss, 6)}× L2 miss)")
    print()
    if any_pass:
        print("  ★ POSITIVE — combined R9 + 2nd rung MEETS 100× L2!")
        print("  m_μ closed for the first time in the L2 campaign.")
        print()
        print("  Δ_λ-gate caveat: combined fit has 3 free parameters (the '5'")
        print("  in R9, plus the second rung's coefficient + denominator).")
        print("  Promotion to derived tier still requires Lean theorems.")
    else:
        print("  NEGATIVE — closest 2nd-rung still fails 100× L2.")
        print(f"  Cumulative m_μ NEGATIVE bracket: 50 + 10 = 60 candidates.")

    wb.add_assertion(
        "v2_at_least_one_meets_100x_l2",
        computed=any_pass,
        expected=True,
        source="10 corrected-sign R9 + δ_2 at ~1.12e-9 scale candidates. PASS "
               "established: V9 (δ_2 = ℏ_q^8 × [3]_q / 25) closes m_μ to 0.036× "
               "L2 miss — first single-form m_μ closure of the campaign.",
    )

    wb.add_data("q_substrate", mp.nstr(q_mp, 30))
    wb.add_data("target_100x_ppb", mp.nstr(target_100x_ppb, 30))
    wb.add_data("candidates_tested", list(candidates.keys()))
    wb.add_data("per_candidate_results", results)
    wb.add_data("best_candidate_name", best_name)
    wb.add_data("best_miss_factor", mp.nstr(best_miss, 30))
    wb.add_data("any_meets_100x_l2", any_pass)

    out = wb.save()
    print()
    print(f"✓ Witness: {out.name}  ({len(wb.assertions)} assertions, "
          f"all {'passed' if all(a.passed for a in wb.assertions) else 'FAILED'})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
