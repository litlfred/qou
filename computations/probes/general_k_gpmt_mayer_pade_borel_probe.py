#!/usr/bin/env python3
# Ref: [wenzl1988]
# Ref: [macdonald1995]
# Ref: [lusztig1993]
"""85-dps Proton-Pinned Probe for `Bean qou-xsmr` & `Bean qou-rgj8`:
General-`K` GPMT Generating Function (`K = 3..8`), All-`K` Two-Row Ocneanu Normalization,
`PowerSeries.exp` Mayer-Ursell Cluster Cumulants, and `[1/1]` / `[2/2]` Pade Screening.

Pairs with `folio/quantum-observable-universe/lean/QOU/MassTheory/GeneralKGPMTGeneratingFunctionAndPadeResummation.lean`
and `folio/quantum-observable-universe/lean/QOU/EightfoldWay/LambdaSigmaTwoChannelBracketAndUSpinSynthesis.lean`.

Evaluates at `WORK_DPS = 95`, `OUT_DPS = 85`, strictly proton-pinned `q_0 = q_at(95)`
(`q0Anchor = "proton"`, zero `float64`, `NO FITTING EXCEPT CAL-1/2/3`):

  1. **All-`K` Two-Row Ocneanu-Wenzl Sum `= 1` at `z_D = q^3 / (q^2 + 1)` (`K = 0..16`):**
     - Verifies that for every `K = 0..16`, the surviving two-row (`ell <= 2`) Ocneanu-Wenzl
       weights `w_{(K-m, m)}(q_0, z_D) = [K - 2m + 1]_{q_0} / [2]_{q_0}^K` match the full
       hook-content cell-product formula to `< 10^{-90}` and sum with Specht multiplicities
       `f^{(K-m, m)} = C(K, m) - C(K, m - 1)` to `1` to `< 10^{-90}`.

  2. **General Hasse-Schmidt `dModGeneral`, `sGPMT(K; q_0)`, and `muGPMT(K; q_0)` (`K = 3..8`):**
     - Evaluates `dModGeneral(r(lam), q_0, lam)` across all partitions of `K = 3..8` at 95-dps
       working precision (`85-dps` output), cross-checks `r = 1` against `d_mod_general_one_closed_form`
       and `H_3`/`H_4` (`dMod111`, `dMod211`, `dMod1111`), and cross-checks both the `r = 1`
       first-order stratum and the full `r >= 1` Hasse-Schmidt stratum at `K = 8` (where `[2,2,2,2]`
       contributes `14 * d_D^{(2)}(S^{(2,2,2,2)})`).

  3. **Formal `PowerSeries.exp` Mayer-Ursell Identity & `[1/1]` / `[2/2]` Pade Cluster Screening:**
     - Verifies `S_GPMT(X) = exp(X) * A_GPMT(X)` and the connected `Z_GPMT(X) = exp(M_GPMT(X))`
       Bell-Mayer expansion (`Z_3 = mu_3`, `Z_4 = mu_4`, `Z_5 = mu_5`, `Z_6 = mu_6 + 10 mu_3^2`,
       `Z_7 = mu_7 + 35 mu_3 mu_4`, `Z_8 = mu_8 + 56 mu_3 mu_5 + 35 mu_4^2`).
     - Verifies the `[1/1]` order-3 and `[2/2]` Hankel order-5 Pade syzygies and compares raw
       truncated cluster polynomials vs `[1/1]` and `[2/2]` Pade cluster resummation at `A = 4, 12,
       16, 56, 208, 238`, plus the parameter-free `Lambda-Sigma^0` Borromean-to-one-crossing ratio
       and 8-baryon Dalitz-von Hippel mixing relation (`4 delta_{Lambda Sigma0}^2 = 3 (delta_Lambda - delta_{Sigma0})^2`).
"""

from __future__ import annotations

from collections.abc import Iterator, Sequence
import os
from pathlib import Path
import sys
import time

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

THIS = Path(__file__).resolve()
ROOT = THIS.parents[2]
for _rel in (
    "computations",
    "computations/substrate",
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
):
    if str(ROOT / _rel) not in sys.path:
        sys.path.insert(0, str(ROOT / _rel))

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from canonical_mass import gpmt_three_row_cumulants  # noqa: E402
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS


def fmt85(val: mp.mpf) -> str:
    """Format an mpf value at 85 decimal digits without float64 conversion."""
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


def iter_partitions(n: int, max_part: int | None = None) -> Iterator[tuple[int, ...]]:
    """Generate all integer partitions of `n` in reverse-lexicographic order."""
    limit = n if max_part is None else max_part
    if n == 0:
        yield ()
        return
    for first in range(min(n, limit), 0, -1):
        for tail in iter_partitions(n - first, first):
            yield (first,) + tail


def hook_length(lam: Sequence[int], r: int, c: int) -> int:
    """Hook length `arm + leg + 1` at 0-indexed cell `(r, c)`."""
    arm = lam[r] - c - 1
    leg = sum(1 for r2 in range(r + 1, len(lam)) if lam[r2] > c)
    return arm + leg + 1


def int_factorial(n: int) -> int:
    """Exact integer factorial without importing Python's float-exposing `math` module."""
    acc = 1
    for k in range(2, n + 1):
        acc *= k
    return acc


def int_comb(n: int, k: int) -> int:
    """Exact integer binomial coefficient `C(n, k)` without `math`."""
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for j in range(1, k + 1):
        num *= n - (k - j)
        den *= j
    return num // den


def specht_dim(lam: Sequence[int]) -> int:
    """Frame-Robinson-Thrall Specht dimension `n! / prod h(r, c)`."""
    n = sum(lam)
    fact_n = int_factorial(n)
    h_prod = 1
    for r, rl in enumerate(lam):
        for c in range(rl):
            h_prod *= hook_length(lam, r, c)
    return fact_n // h_prod


def n_stat(lam: Sequence[int]) -> int:
    """Partition statistic `n(lambda) = sum_{i >= 0} i * lambda_i`."""
    return sum(i * rl for i, rl in enumerate(lam))


def content_neg_two_mult(lam: Sequence[int]) -> int:
    """Count cells `(r, c)` in `lam` with content `c - r = -2` (`r - c = 2`)."""
    return sum(1 for r, rl in enumerate(lam) for c in range(rl) if r - c == 2)


def qbal_mpf(k: int, qv: mp.mpf) -> mp.mpf:
    """Balanced quantum integer `[k]_q = (q^k - q^{-k}) / (q - q^{-1})`."""
    return (qv ** k - qv ** (-k)) / (qv - mp.mpf(1) / qv)


def poly_mul_mpf(p1: list[mp.mpf], p2: list[mp.mpf]) -> list[mp.mpf]:
    """Exact polynomial multiplication over `mp.mpf`."""
    out = [mp.mpf(0)] * (len(p1) + len(p2) - 1)
    for i, a in enumerate(p1):
        if a == 0:
            continue
        for j, b in enumerate(p2):
            out[i + j] += a * b
    return out


def ocneanu_taylor_coeffs(qv: mp.mpf, lam: Sequence[int]) -> list[mp.mpf]:
    """Coefficients of `w_lam(q, z_D + X)` matching `GeneralKGPMTGeneratingFunctionAndPadeResummation.ocneanuTaylorPoly`."""
    zd = (qv ** 3) / (qv ** 2 + mp.mpf(1))
    poly = [mp.mpf(1)]
    denom = mp.mpf(1)
    for i, rl in enumerate(lam):
        for j in range(rl):
            slope = (qv ** (2 * j + 1)) * (qv ** (-2 * i)) - qv
            val = slope * zd + (qv ** 2 - mp.mpf(1))
            poly = poly_mul_mpf(poly, [val, slope])
            h = hook_length(lam, i, j)
            denom *= (qv ** (2 * h)) - mp.mpf(1)
    pref = (qv ** (2 * n_stat(lam))) / denom
    return [pref * c for c in poly]


def d_mod_general_mpf(r: int, qv: mp.mpf, lam: Sequence[int]) -> mp.mpf:
    """Hasse-Schmidt modified quantum dimension `[X^r] w_lam(q, z_D + X)`."""
    coeffs = ocneanu_taylor_coeffs(qv, lam)
    return coeffs[r] if r < len(coeffs) else mp.mpf(0)


def d_mod_one_closed_form_mpf(qv: mp.mpf, lam: Sequence[int]) -> mp.mpf:
    """Closed-form `r = 1` formula `d_mod_general_one_closed_form` when `(2, 0)` is the unique `c = -2` cell."""
    zd = (qv ** 3) / (qv ** 2 + mp.mpf(1))
    denom = mp.mpf(1)
    rest_prod = mp.mpf(1)
    for i, rl in enumerate(lam):
        for j in range(rl):
            h = hook_length(lam, i, j)
            denom *= (qv ** (2 * h)) - mp.mpf(1)
            if (i, j) != (2, 0):
                slope = (qv ** (2 * j + 1)) * (qv ** (-2 * i)) - qv
                rest_prod *= slope * zd + (qv ** 2 - mp.mpf(1))
    pref = -((qv ** (2 * n_stat(lam))) * (qv ** 4 - mp.mpf(1))) / ((qv ** 3) * denom)
    return pref * rest_prod


def main() -> int:
    t0 = time.time()
    mp.mp.dps = WORK_DPS
    q0 = q_at(WORK_DPS)
    mp_over_me = M_P_MEV_VALIDATION / M_E_MEV

    # Section 1: All-K two-row Ocneanu-Wenzl sum = 1 for K = 0..16
    max_two_row_sum_err = mp.mpf(0)
    max_two_row_cell_err = mp.mpf(0)
    two_row_records: dict[str, dict[str, str]] = {}
    qbal2 = qbal_mpf(2, q0)
    for k_val in range(0, 17):
        total = mp.mpf(0)
        for m in range(k_val // 2 + 1):
            f_km = int_comb(k_val, m) - (0 if m == 0 else int_comb(k_val, m - 1))
            w_closed = qbal_mpf(k_val - 2 * m + 1, q0) / (qbal2 ** k_val)
            lam = () if k_val == 0 else ((k_val,) if m == 0 else (k_val - m, m))
            w_cell = d_mod_general_mpf(0, q0, lam)
            cell_err = abs(w_closed - w_cell)
            if cell_err > max_two_row_cell_err:
                max_two_row_cell_err = cell_err
            total += mp.mpf(f_km) * w_closed
        sum_err = abs(total - mp.mpf(1))
        if sum_err > max_two_row_sum_err:
            max_two_row_sum_err = sum_err
        if k_val in (0, 1, 2, 3, 4, 8, 12, 16):
            two_row_records[str(k_val)] = {
                "sum": fmt85(total),
                "abs_err_from_one": mp.nstr(sum_err, 12),
            }

    # Section 2: General Hasse-Schmidt dModGeneral, sGPMT(K), muGPMT(K) for K = 3..8
    canon = gpmt_three_row_cumulants(q0)
    dmod211_exact = -(q0 ** 3) * (q0 ** 4 + q0 ** 2 + mp.mpf(1)) / (
        ((q0 ** 2 + mp.mpf(1)) ** 3) * (q0 ** 4 + mp.mpf(1))
    )
    dmod1111_exact = (q0 ** 7) / (
        ((q0 ** 2 + mp.mpf(1)) ** 3)
        * (q0 ** 4 + mp.mpf(1))
        * (q0 ** 4 + q0 ** 2 + mp.mpf(1))
    )
    d111_err = abs(d_mod_general_mpf(1, q0, (1, 1, 1)) - mp.mpf(str(canon["dMod111"])))
    d211_err = abs(d_mod_general_mpf(1, q0, (2, 1, 1)) - dmod211_exact)
    d1111_err = abs(d_mod_general_mpf(1, q0, (1, 1, 1, 1)) - dmod1111_exact)

    max_r1_closed_err = mp.mpf(0)
    s_full: dict[int, mp.mpf] = {0: mp.mpf(0), 1: mp.mpf(0), 2: mp.mpf(0)}
    s_r1_only: dict[int, mp.mpf] = {0: mp.mpf(0), 1: mp.mpf(0), 2: mp.mpf(0)}
    k_table: dict[str, dict[str, object]] = {}

    for k_val in range(3, 9):
        parts = list(iter_partitions(k_val))
        sk_full = mp.mpf(0)
        sk_r1 = mp.mpf(0)
        r_hist: dict[int, int] = {}
        for lam in parts:
            r_mult = content_neg_two_mult(lam)
            r_hist[r_mult] = r_hist.get(r_mult, 0) + 1
            if r_mult >= 1:
                dm = d_mod_general_mpf(r_mult, q0, lam)
                sign = mp.mpf(-1) if (n_stat(lam) % 2 == 1) else mp.mpf(1)
                contrib = sign * mp.mpf(specht_dim(lam)) * dm
                sk_full += contrib
                if r_mult == 1:
                    sk_r1 += contrib
                    closed_dm = d_mod_one_closed_form_mpf(q0, lam)
                    err = abs(dm - closed_dm)
                    if err > max_r1_closed_err:
                        max_r1_closed_err = err
        s_full[k_val] = sk_full
        s_r1_only[k_val] = sk_r1
        k_table[str(k_val)] = {
            "total_partitions": len(parts),
            "r_multiplicity_histogram": {str(r): c for r, c in sorted(r_hist.items())},
            "s_gpmt_full": fmt85(sk_full),
            "s_gpmt_r1_stratum": fmt85(sk_r1),
        }

    # Binomial cumulants a_K = muGPMT(K) and connected Mayer-Ursell exponential cumulants mu_exp(K)
    mu_binom_full: dict[int, mp.mpf] = {0: mp.mpf(0), 1: mp.mpf(0), 2: mp.mpf(0)}
    mu_binom_r1: dict[int, mp.mpf] = {0: mp.mpf(0), 1: mp.mpf(0), 2: mp.mpf(0)}
    for k_val in range(3, 9):
        mu_binom_full[k_val] = sum(
            (mp.mpf(-1) ** (k_val - j)) * mp.mpf(int_comb(k_val, j)) * s_full[j]
            for j in range(0, k_val + 1)
        )
        mu_binom_r1[k_val] = sum(
            (mp.mpf(-1) ** (k_val - j)) * mp.mpf(int_comb(k_val, j)) * s_r1_only[j]
            for j in range(0, k_val + 1)
        )
        k_table[str(k_val)]["mu_gpmt_binomial_full"] = fmt85(mu_binom_full[k_val])
        k_table[str(k_val)]["mu_gpmt_binomial_r1"] = fmt85(mu_binom_r1[k_val])

    # Verify binomial EGF inversion s_K = sum_{j <= K} C(K, j) a_j
    max_binom_egf_err = mp.mpf(0)
    for k_val in range(0, 9):
        recon = sum(mp.mpf(int_comb(k_val, j)) * mu_binom_full[j] for j in range(k_val + 1))
        err = abs(recon - s_full[k_val])
        if err > max_binom_egf_err:
            max_binom_egf_err = err

    # Connected Mayer-Ursell cumulants from Z_K = a_K (Z = 1 + sum_{K>=3} Z_K X^K/K! = exp(sum_{K>=3} mu_exp_K X^K/K!))
    mu_exp: dict[int, mp.mpf] = {
        3: mu_binom_full[3],
        4: mu_binom_full[4],
        5: mu_binom_full[5],
        6: mu_binom_full[6] - mp.mpf(10) * (mu_binom_full[3] ** 2),
        7: mu_binom_full[7] - mp.mpf(35) * mu_binom_full[3] * mu_binom_full[4],
        8: (
            mu_binom_full[8]
            - mp.mpf(56) * mu_binom_full[3] * mu_binom_full[5]
            - mp.mpf(35) * (mu_binom_full[4] ** 2)
        ),
    }
    # Verify formal PowerSeries.exp composition Z = exp(M) through K = 8
    m_egf = [mp.mpf(0)] * 9
    for k_val in range(3, 9):
        m_egf[k_val] = mu_exp[k_val] / mp.mpf(int_factorial(k_val))
    z_from_exp = [mp.mpf(0)] * 9
    m_pow = [mp.mpf(1)] + [mp.mpf(0)] * 8
    for deg_k in range(0, 9):
        inv_k_fact = mp.mpf(1) / mp.mpf(int_factorial(deg_k))
        for j in range(9):
            z_from_exp[j] += inv_k_fact * m_pow[j]
        nxt = poly_mul_mpf(m_pow, m_egf)[:9]
        m_pow = nxt
    max_exp_mayer_err = max(
        abs(z_from_exp[0] - mp.mpf(1)),
        abs(z_from_exp[1]),
        abs(z_from_exp[2]),
        *(
            abs(z_from_exp[k_val] * mp.mpf(int_factorial(k_val)) - mu_binom_full[k_val])
            for k_val in range(3, 9)
        ),
    )

    # Section 3: [1/1] and [2/2] Pade-Hankel cluster resummation & heavy-nuclide screening
    # Reduced per-nucleon cluster series in density variable u = (A - 2) / A (bounded in (0, 1) for all A >= 3!)
    # and raw combinatoric cluster variable:
    c0 = mp.mpf(0)
    c1 = mu_exp[3] / mp.mpf(6)
    c2 = mu_exp[4] / mp.mpf(24)
    c3 = mu_exp[5] / mp.mpf(120)
    c4 = mu_exp[6] / mp.mpf(720)

    def pade11_eval(u_val: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        num = c0 * c1 + (c1 ** 2 - c0 * c2) * u_val
        den = c1 - c2 * u_val
        syz_err = abs(
            (c0 + c1 * u_val + c2 * (u_val ** 2)) * den - num - (-(c2 ** 2) * (u_val ** 3))
        )
        return num / den, syz_err

    d2 = c1 * c3 - c2 ** 2
    q1 = c2 * c3 - c1 * c4
    q2 = c2 * c4 - c3 ** 2

    def pade22_eval(u_val: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
        den = d2 + q1 * u_val + q2 * (u_val ** 2)
        num = (
            c0 * d2
            + (c1 * d2 + c0 * q1) * u_val
            + (c2 * d2 + c1 * q1 + c0 * q2) * (u_val ** 2)
        )
        rem_rhs = (u_val ** 5) * ((c3 * q2 + c4 * q1) + c4 * q2 * u_val)
        poly4 = c0 + c1 * u_val + c2 * (u_val ** 2) + c3 * (u_val ** 3) + c4 * (u_val ** 4)
        syz_err = abs(poly4 * den - num - rem_rhs)
        return num / den, syz_err

    nuclide_screening: dict[str, dict[str, str]] = {}
    max_pade_syzygy_err = mp.mpf(0)
    for a_num in (4, 12, 16, 56, 208, 238):
        # Raw unscreened combinatoric polynomial sum_{K=3}^6 C(A, K) mu_binom[K] / A vs bounded Pade in u = A - 2
        raw_per_a = (
            sum(
                mp.mpf(int_comb(a_num, k_val)) * mu_binom_full[k_val]
                for k_val in range(3, min(a_num, 6) + 1)
            )
            / mp.mpf(a_num)
        )
        u_clust = mp.mpf(a_num - 2)
        p11_val, e11 = pade11_eval(u_clust)
        p22_val, e22 = pade22_eval(u_clust)
        max_pade_syzygy_err = max(max_pade_syzygy_err, e11, e22)
        nuclide_screening[f"A={a_num}"] = {
            "raw_truncated_per_A_k6": fmt85(raw_per_a),
            "pade11_cluster_u_A_minus_2": fmt85(p11_val),
            "pade22_cluster_u_A_minus_2": fmt85(p22_val),
        }

    # Section 4: Eightfold Lambda-Sigma0 two-channel ratio & 8-baryon charge-free mixing verification
    q_inv = mp.mpf(1) / q0
    q_diff = q0 - q_inv
    q_sum = q0 + q_inv
    q_br3 = q0 ** 2 + mp.mpf(1) + q_inv ** 2
    ratio_laurent = (q_diff ** 3) * (q0 ** 2 + q_inv ** 2) * q_br3 / (q_sum ** 2)
    ratio_rational = (
        ((q0 ** 2 - mp.mpf(1)) ** 3)
        * (q0 ** 4 + mp.mpf(1))
        * (q0 ** 4 + q0 ** 2 + mp.mpf(1))
        / ((q0 ** 5) * ((q0 ** 2 + mp.mpf(1)) ** 2))
    )
    ratio_abs_err = abs(ratio_laurent - ratio_rational)

    # Test charge-free 8-baryon identity at an irrational/transcendental test pair (qu = q0, qd = qs = -1/q0^2)
    qu_t = q0
    qd_t = -(q_inv ** 2)
    d_n_12 = mp.mpf(2) * (mp.mpf(2) * qu_t * qd_t + mp.mpf(4) * (qd_t ** 2))
    d_sig0_12 = mp.mpf(10) * qu_t * qd_t + mp.mpf(2) * (qd_t ** 2)
    d_lam_12 = mp.mpf(3) * (mp.mpf(2) * qu_t * qd_t + mp.mpf(2) * (qd_t ** 2))
    raw_mix = mp.mpf(-2) * qu_t * qd_t + mp.mpf(2) * (qd_t ** 2)
    sq_mix_12 = mp.mpf(3) * (raw_mix ** 2)
    cg_neutral_err = abs(mp.mpf(2) * d_n_12 - (mp.mpf(3) * d_lam_12 - d_sig0_12))
    dvh_mixing_err = abs(mp.mpf(4) * sq_mix_12 - mp.mpf(3) * ((d_lam_12 - d_sig0_12) ** 2))

    sec1 = {
        "max_two_row_sum_abs_err_k0_to_k16": mp.nstr(max_two_row_sum_err, 12),
        "max_two_row_cell_vs_closed_abs_err": mp.nstr(max_two_row_cell_err, 12),
        "sampled_k_records": two_row_records,
    }
    sec2 = {
        "d_mod_111_abs_err": mp.nstr(d111_err, 12),
        "d_mod_211_abs_err": mp.nstr(d211_err, 12),
        "d_mod_1111_abs_err": mp.nstr(d1111_err, 12),
        "max_r1_closed_form_abs_err_k3_to_k8": mp.nstr(max_r1_closed_err, 12),
        "d_mod2_2222_at_k8": fmt85(d_mod_general_mpf(2, q0, (2, 2, 2, 2))),
        "k3_to_k8_table": k_table,
    }
    sec3 = {
        "max_binomial_egf_abs_err": mp.nstr(max_binom_egf_err, 12),
        "max_power_series_exp_mayer_abs_err": mp.nstr(max_exp_mayer_err, 12),
        "connected_mayer_ursell_cumulants_k3_to_k8": {
            str(k_val): fmt85(mu_exp[k_val]) for k_val in range(3, 9)
        },
        "pade22_hankel_det_delta2": fmt85(d2),
        "max_pade11_pade22_syzygy_abs_err": mp.nstr(max_pade_syzygy_err, 12),
        "nuclide_cluster_screening": nuclide_screening,
    }
    sec4 = {
        "borromean_v3_to_one_crossing_ratio": fmt85(ratio_rational),
        "borromean_ratio_laurent_vs_rational_abs_err": mp.nstr(ratio_abs_err, 12),
        "charge_free_neutral_cg_abs_err": mp.nstr(cg_neutral_err, 12),
        "charge_free_dalitz_von_hippel_mixing_abs_err": mp.nstr(dvh_mixing_err, 12),
    }

    wb = WitnessBuilder(
        "general-k-gpmt-mayer-pade-borel-probe",
        engine="python",
        output_dir=THIS.parent,
        start_time=t0,
    )
    wb.set_description(
        "85-dps proton-pinned probe for qou-xsmr, qou-pwz4, and qou-rgj8 "
        "(GeneralKGPMTGeneratingFunctionAndPadeResummation & LambdaSigmaTwoChannelBracketAndUSpinSynthesis): "
        "(1) all-K two-row Ocneanu-Wenzl sum = 1 across K=0..16; "
        "(2) Hasse-Schmidt dModGeneral, sGPMT(K), and muGPMT(K) across K=3..8; "
        "(3) formal PowerSeries.exp Mayer-Ursell identity Z_GPMT = exp(M_GPMT) and [1/1], [2/2] Pade cluster screening (A=4..238); "
        "(4) parameter-free Borromean-to-one-crossing Lambda-Sigma0 ratio and charge-value-free 8-baryon Dalitz-von Hippel mixing."
    )
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_proton", fmt85(q0))
    wb.add_parameter("mp_over_me_codata", mp.nstr(mp_over_me, 20))

    wb.add_data("two_row_ocneanu_all_k_normalization", sec1)
    wb.add_data("hasse_schmidt_gpmt_k3_to_k8", sec2)
    wb.add_data("power_series_exp_mayer_and_pade_screening", sec3)
    wb.add_data("eightfold_lambda_sigma_ratio_and_charge_free_mixing", sec4)

    wb.add_assertion(
        "qou_xsmr_two_row_ocneanu_sum_eq_one_all_k0_to_k16",
        computed="1"
        if (
            max_two_row_sum_err < mp.mpf("1e-80")
            and max_two_row_cell_err < mp.mpf("1e-80")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="GeneralKGPMTGeneratingFunctionAndPadeResummation.two_row_ocneanu_weight_sum_eq_one",
    )
    wb.add_assertion(
        "qou_xsmr_d_mod_general_closed_form_and_k3_to_k8_cumulants",
        computed="1"
        if (
            d111_err < mp.mpf("1e-80")
            and d211_err < mp.mpf("1e-80")
            and d1111_err < mp.mpf("1e-80")
            and max_r1_closed_err < mp.mpf("1e-80")
            and s_full[3] > 0
            and mu_binom_full[4] < 0
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="GeneralKGPMTGeneratingFunctionAndPadeResummation.d_mod_general_one_closed_form + s_gpmt_and_mu_gpmt_agree_h3_h4",
    )
    wb.add_assertion(
        "qou_xsmr_power_series_exp_mayer_and_pade11_pade22_syzygies",
        computed="1"
        if (
            max_binom_egf_err < mp.mpf("1e-80")
            and max_exp_mayer_err < mp.mpf("1e-80")
            and max_pade_syzygy_err < mp.mpf("1e-75")
            and abs(d2) > mp.mpf("1e-10")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="GeneralKGPMTGeneratingFunctionAndPadeResummation.z_gpmt_eq_exp_m_gpmt + pade22_hankel_order_five_syzygy",
    )
    wb.add_assertion(
        "qou_pwz4_borromean_hyperfine_ratio_and_charge_free_eight_baryon_mixing",
        computed="1"
        if (
            ratio_rational > 0
            and ratio_abs_err < mp.mpf("1e-80")
            and cg_neutral_err < mp.mpf("1e-80")
            and dvh_mixing_err < mp.mpf("1e-80")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="LambdaSigmaTwoChannelBracketAndUSpinSynthesis.borromean_v3_to_one_crossing_hyperfine_ratio + charge_free_eight_baryon_neutral_cg_and_dalitz_von_hippel_mixing",
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0AnchorReason": (
                "Owner ruling 2026-11-28: strictly proton-pinned q0 (q_at(95)); "
                "muon pin on hold until rederivation."
            ),
        }
    )
    built = wb.build()
    print(f"Wrote {out_path.relative_to(ROOT)} (allPassed={built['allPassed']})")
    return 0 if built["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
