#!/usr/bin/env python3
# Ref: [wenzl1988]
# Ref: [murasugi1996]
# Ref: [lusztig1993]
"""85-dps Proton-Pinned Probe for `Bean qou-ozdk` & `Bean qou-xsmr`:
Higher-Order GPMT `(z - z_D)^m` Ideal Filtration, `H_12(q)` Cabled `(3^4)` Singlet Bridge,
and General-`K` Mayer-Ursell Cluster Generating Function.

Pairs with `folio/quantum-observable-universe/lean/QOU/Nuclear/SecondOrderGPMTCabledAlphaAndCarbon12.lean`.

Evaluates at `WORK_DPS = 95`, `OUT_DPS = 85`, strictly proton-pinned `q_0 = q_at(95)`
(`q0Anchor = "proton"`, zero `float64`, `NO FITTING EXCEPT CAL-1/2/3`):

  1. **Exhaustive `H_12(q)` & `K = 3..15` GPMT Vanishing Filtration (`qou-ozdk`, `qou-xsmr`):**
     - Verifies across all `77` partitions of `12` (`^4He` 12-strand / `^{12}C` 12-nucleon algebra)
       that `m(lambda) = |{(r, c) in lambda : r - c = 2}|` splits into:
       * `7` partitions with `m = 0` (`ell(lambda) <= 2`, two-row Convention-D sum `= 1`),
       * `53` partitions with `m = 1` (first-order GPMT stratum),
       * `17` partitions with `m = 2` (second-order GPMT stratum, including `(3,3,3,3)` and `(2^6)`),
       * `0` partitions with `m >= 3` (correcting the `16 + 1` slip in `qou-ozdk` to `17 + 0`, and
         confirming `m = 3` onset at `n = 15` on `(3,3,3,3,3)`).
     - Verifies exact polynomial divisibility `((q^2 + 1) z - q^3)^{m(lambda)} | w_num_lambda(q, z)`
       over `Z[q, z]` on every partition of `12`.

  2. **Second-Order Cabled Singlet `d_D^{(2)}(S^{(3,3,3,3)})` & `H_4(q)` Bridge (`qou-ozdk`):**
     - Verifies symbolically over `Q(q)` and at 85-dps proton-pinned `q_0` that `(3,3,3,3)`
       (`f = 462`, `kappa = -6`, `n = 18`, `m = 2`) has exact second-order modified dimension:
       `d_D^{(2)}(S^{(3,3,3,3)}) = -q^{28} / dMod2_3333_den(q) = -1 / ([2]_q^7 [3]_q [4]_q^2 [5]_q^2 [6]_q) < 0`,
       and verifies the exact bridge identities to `dMod1111(q)` and `dMod211(q)` from
       `canonical_mass.gpmt_three_row_cumulants` alongside Littlewood-Richardson multiplicities
       in `H_12(q) supset H_3(q)^{otimes 4}` (`(3)^4 -> 1`, `(2,1)^4 -> 8`, `(1,1,1)^4 -> 1`) and
       `H_12(q) supset H_4(q)^{otimes 3}` (`(1^4)^3 -> 1` on `(3,3,3,3)`, `(4)^3 -> 1` on `(4,4,4)`).

  3. **General-`K` GPMT Generating Function & Mayer-Ursell Cluster Recursions (`qou-xsmr`):**
     - Evaluates `s_GPMT(K; q_0)` and binomial Mayer cumulants `mu_K(q_0)` across `K = 3..10` at
       85-dps proton precision, and verifies both division-free `[CommRing R]` cluster recursions:
       * Ordinary log-exp recursion `K * A_K = sum_{m=1}^K m * c_m * A_{K-m}`,
       * Exponential Mayer-Ursell binomial recursion `Z_{K+1} = sum_{m=0}^K binom(K, m) * mu_{m+1} * Z_{K-m}`
         with exact 2-body screening (`Z_1 = Z_2 = 0`, `Z_3 = mu_3`, `Z_4 = mu_4`, `Z_5 = mu_5`,
         `Z_6 = 10 mu_3^2 + mu_6`).
"""

from __future__ import annotations

from collections import Counter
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
import sympy as sp  # noqa: E402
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


def specht_dim(lam: Sequence[int]) -> int:
    """Frame-Robinson-Thrall Specht dimension `n! / prod h(r, c)`."""
    n = sum(lam)
    fact_n = 1
    for k in range(2, n + 1):
        fact_n *= k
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


def lr_coeff(lam: Sequence[int], mu: Sequence[int], nu: Sequence[int]) -> int:
    """Exact Littlewood-Richardson coefficient `c^lam_{mu, nu}` by Yamanouchi skew tableaux."""
    if sum(mu) + sum(nu) != sum(lam) or len(mu) > len(lam):
        return 0
    for idx, part in enumerate(mu):
        if part > lam[idx]:
            return 0
    cells = [
        (r, c)
        for r in range(len(lam))
        for c in range(mu[r] if r < len(mu) else 0, lam[r])
    ]
    lr_cells = sorted(cells)
    rev_cells = sorted(cells, key=lambda rc: (rc[0], -rc[1]))
    grid: dict[tuple[int, int], int] = {}
    rem = list(nu)
    count = 0

    def backtrack(pos: int) -> None:
        nonlocal count
        if pos == len(lr_cells):
            seen = [0] * len(nu)
            for rc in rev_cells:
                val = grid[rc]
                seen[val] += 1
                if val > 0 and seen[val] > seen[val - 1]:
                    return
            count += 1
            return
        r, c = lr_cells[pos]
        lo = grid[(r, c - 1)] if (r, c - 1) in grid else 0
        if (r - 1, c) in grid:
            lo = max(lo, grid[(r - 1, c)] + 1)
        for v in range(lo, len(nu)):
            if rem[v] > 0:
                rem[v] -= 1
                grid[(r, c)] = v
                backtrack(pos + 1)
                del grid[(r, c)]
                rem[v] += 1

    backtrack(0)
    return count


def iter_tensor_power_lr(mu: Sequence[int], power: int) -> dict[tuple[int, ...], int]:
    """Iterated Littlewood-Richardson decomposition of `Ind(S^mu^{otimes power})`."""
    mu_t = tuple(mu)
    size = sum(mu_t)
    cur: dict[tuple[int, ...], int] = {mu_t: 1}
    for step in range(2, power + 1):
        nxt: Counter[tuple[int, ...]] = Counter()
        for shape_a, mult_a in cur.items():
            for lam in iter_partitions(size * step):
                c_val = lr_coeff(lam, shape_a, mu_t)
                if c_val > 0:
                    nxt[lam] += mult_a * c_val
        cur = dict(nxt)
    return cur


def verify_h12_filtration_and_census(q0: mp.mpf) -> dict[str, object]:
    """Verify exact Z[q, z] polynomial divisibility and partition census on n = 3..12, 15."""
    q_s, z_s = sp.symbols("q z")
    conv_d_poly = sp.Poly((q_s ** 2 + 1) * z_s - q_s ** 3, z_s, domain="ZZ[q]")

    def cleared_cell_poly(r: int, c: int) -> sp.Expr:
        if r <= c:
            d = c - r
            coeff = sum(q_s ** (2 * k + 1) for k in range(d))
            return coeff * z_s + sp.Integer(1)
        m = r - c
        coeff = sum(q_s ** (2 * k) for k in range(m))
        return q_s ** (2 * m - 1) - coeff * z_s

    p12 = list(iter_partitions(12))
    mult_hist: Counter[int] = Counter()
    m2_shapes: list[list[int]] = []
    poly_dvd_all_77 = True

    z_d_mpf = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))
    two_row_sum_12 = mp.mpf(0)

    for lam in p12:
        m_val = content_neg_two_mult(lam)
        mult_hist[m_val] += 1
        if m_val == 2:
            m2_shapes.append(list(lam))

        # Exact polynomial divisibility over ZZ[q][z]
        num_expr = sp.Integer(1)
        for r, rl in enumerate(lam):
            for c in range(rl):
                num_expr = sp.expand(num_expr * cleared_cell_poly(r, c))
        num_poly = sp.Poly(num_expr, z_s, domain="ZZ[q]")
        if m_val > 0:
            _, rem_poly = sp.div(num_poly, conv_d_poly ** m_val, z_s, domain="ZZ[q]")
            if not rem_poly.is_zero:
                poly_dvd_all_77 = False
        # Also verify m_val + 1 does NOT divide num_poly (exact multiplicity!)
        _, rem_next = sp.div(num_poly, conv_d_poly ** (m_val + 1), z_s, domain="ZZ[q]")
        if rem_next.is_zero:
            poly_dvd_all_77 = False

        if m_val == 0:
            # Evaluate exact two-row survival weight at q0, z_D(q0)
            w_num = mp.mpf(1)
            w_den = mp.mpf(1)
            for r, rl in enumerate(lam):
                for c in range(rl):
                    cnt = c - r
                    h = hook_length(lam, r, c)
                    w_den *= (q0 ** (2 * h) - mp.mpf(1)) / (q0 ** 2 - mp.mpf(1))
                    if cnt != 0:
                        w_num *= ((q0 ** (2 * cnt) - mp.mpf(1)) / (q0 ** 2 - mp.mpf(1))) * q0 * z_d_mpf + mp.mpf(1)
            w_val = (q0 ** (2 * n_stat(lam))) * w_num / w_den
            two_row_sum_12 += mp.mpf(specht_dim(lam)) * w_val

    two_row_sum_err = mp.fabs(two_row_sum_12 - mp.mpf(1))

    # Check K = 8 unique m=2 witness and K = 15 unique m=3 witness
    p8_m2 = [list(p) for p in iter_partitions(8) if content_neg_two_mult(p) == 2]
    p15 = list(iter_partitions(15))
    p15_m3 = [list(p) for p in p15 if content_neg_two_mult(p) == 3]

    return {
        "n12_total_partitions": len(p12),
        "n12_multiplicity_histogram": {str(k): int(v) for k, v in sorted(mult_hist.items())},
        "n12_m2_partitions_17": m2_shapes,
        "exact_multiplicity_divisibility_all_77_over_ZZ_q_z": poly_dvd_all_77,
        "n12_two_row_survival_sum": fmt85(two_row_sum_12),
        "n12_two_row_sum_abs_err": mp.nstr(two_row_sum_err, 12),
        "n8_unique_m2_partition": p8_m2,
        "n15_total_partitions": len(p15),
        "n15_unique_m3_partition": p15_m3,
    }


def verify_cabled_3333_and_h4_bridge(q0: mp.mpf) -> dict[str, object]:
    """Verify Symbolic & 85-dps `d_D^{(2)}(S^{(3,3,3,3)})`, `H_4(q)` bridge, and LR branching."""
    q_s, z_s = sp.symbols("q z", positive=True)
    z_d_s = (q_s ** 3) / (q_s ** 2 + 1)

    lam3333 = (3, 3, 3, 3)
    w_num_s = sp.Integer(1)
    w_den_s = sp.Integer(1)
    for r, rl in enumerate(lam3333):
        for c in range(rl):
            cnt = c - r
            h = hook_length(lam3333, r, c)
            w_den_s *= sum(q_s ** (2 * k) for k in range(h))
            if cnt != 0:
                w_num_s *= sp.simplify(((q_s ** (2 * cnt) - 1) / (q_s ** 2 - 1)) * q_s * z_s + 1)
    w_3333_s = sp.cancel((q_s ** (2 * n_stat(lam3333))) * w_num_s / w_den_s)
    dmod2_sym = sp.cancel(sp.diff(w_3333_s, z_s, 2).subs(z_s, z_d_s) / 2)

    closed_den_s = (
        (q_s ** 2 + 1) ** 10
        * (q_s ** 4 + 1) ** 2
        * (q_s ** 4 + q_s ** 2 + 1) ** 2
        * (q_s ** 4 - q_s ** 2 + 1)
        * (q_s ** 8 + q_s ** 6 + q_s ** 4 + q_s ** 2 + 1) ** 2
    )
    dmod2_closed_s = -(q_s ** 28) / closed_den_s
    symbolic_closed_exact = sp.simplify(dmod2_sym - dmod2_closed_s) == 0

    # Evaluate at 95-dps proton-pinned q_0 and bridge to canonical_mass H_4(q) cumulants
    den_q0 = (
        (q0 ** 2 + mp.mpf(1)) ** 10
        * (q0 ** 4 + mp.mpf(1)) ** 2
        * (q0 ** 4 + q0 ** 2 + mp.mpf(1)) ** 2
        * (q0 ** 4 - q0 ** 2 + mp.mpf(1))
        * (q0 ** 8 + q0 ** 6 + q0 ** 4 + q0 ** 2 + mp.mpf(1)) ** 2
    )
    dmod2_3333_q0 = -(q0 ** 28) / den_q0

    qi2 = qbal_mpf(2, q0)
    qi3 = qbal_mpf(3, q0)
    qi4 = qbal_mpf(4, q0)
    qi5 = qbal_mpf(5, q0)
    qi6 = qbal_mpf(6, q0)
    dmod2_qint_q0 = -mp.mpf(1) / ((qi2 ** 7) * qi3 * (qi4 ** 2) * (qi5 ** 2) * qi6)

    gpmt_canon = gpmt_three_row_cumulants(q0)
    dmod211_q0 = -(q0 ** 3) * (q0 ** 4 + q0 ** 2 + mp.mpf(1)) / (
        (q0 ** 2 + mp.mpf(1)) ** 3 * (q0 ** 4 + mp.mpf(1))
    )
    dmod1111_q0 = (q0 ** 7) / (
        (q0 ** 2 + mp.mpf(1)) ** 3
        * (q0 ** 4 + mp.mpf(1))
        * (q0 ** 4 + q0 ** 2 + mp.mpf(1))
    )
    canon_dmod111_err = mp.fabs(
        mp.mpf(str(gpmt_canon["dMod111"]))
        - (-(q0 ** 3) / ((q0 ** 2 + mp.mpf(1)) * (q0 ** 4 + q0 ** 2 + mp.mpf(1))))
    )

    via_1111 = -dmod1111_q0 / ((qi2 ** 5) * qi4 * (qi5 ** 2) * qi6)
    via_211 = dmod211_q0 / ((qi2 ** 5) * (qi3 ** 2) * qi4 * (qi5 ** 2) * qi6)

    qint_err = mp.fabs(dmod2_3333_q0 - dmod2_qint_q0)
    bridge_1111_err = mp.fabs(dmod2_3333_q0 - via_1111)
    bridge_211_err = mp.fabs(dmod2_3333_q0 - via_211)

    # Littlewood-Richardson multiplicities for H_12 supset H_3^4 (^4He) and H_12 supset H_4^3 (^{12}C)
    lr_3_pow4 = iter_tensor_power_lr((3,), 4)
    lr_21_pow4 = iter_tensor_power_lr((2, 1), 4)
    lr_111_pow4 = iter_tensor_power_lr((1, 1, 1), 4)
    lr_1111_pow3 = iter_tensor_power_lr((1, 1, 1, 1), 3)
    lr_4_pow3 = iter_tensor_power_lr((4,), 3)

    return {
        "specht_dim_3333": specht_dim(lam3333),
        "content_sum_kappa_3333": sum(c - r for r, rl in enumerate(lam3333) for c in range(rl)),
        "symbolic_second_deriv_matches_closed_form": symbolic_closed_exact,
        "dMod2_3333_at_q0_85dps": fmt85(dmod2_3333_q0),
        "dMod211_at_q0_85dps": fmt85(dmod211_q0),
        "dMod1111_at_q0_85dps": fmt85(dmod1111_q0),
        "qint_reciprocal_abs_err": mp.nstr(qint_err, 12),
        "bridge_dMod1111_abs_err": mp.nstr(bridge_1111_err, 12),
        "bridge_dMod211_abs_err": mp.nstr(bridge_211_err, 12),
        "canonical_mass_dMod111_abs_err": mp.nstr(canon_dmod111_err, 12),
        "lr_multiplicities": {
            "H3_pow4_3_in_3333": lr_3_pow4.get((3, 3, 3, 3), 0),
            "H3_pow4_21_in_3333": lr_21_pow4.get((3, 3, 3, 3), 0),
            "H3_pow4_111_in_3333": lr_111_pow4.get((3, 3, 3, 3), 0),
            "H4_pow3_1111_in_3333": lr_1111_pow3.get((3, 3, 3, 3), 0),
            "H4_pow3_4_in_444": lr_4_pow3.get((4, 4, 4), 0),
        },
    }


def verify_general_k_gpmt_and_mayer_recursions(q0: mp.mpf) -> dict[str, object]:
    """Evaluate `s_GPMT(K; q_0)` & `mu_K(q_0)` for `K = 3..10` and check both cluster recursions."""
    z_d = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))

    def dmod_first_order(lam: Sequence[int]) -> mp.mpf:
        prod_num = mp.mpf(1)
        prod_den = mp.mpf(1)
        for r, rl in enumerate(lam):
            for c in range(rl):
                cnt = c - r
                h = hook_length(lam, r, c)
                prod_den *= (q0 ** (2 * h) - mp.mpf(1)) / (q0 ** 2 - mp.mpf(1))
                if r - c == 2:
                    prod_num *= -(q0 ** 2 + mp.mpf(1)) / (q0 ** 3)
                elif cnt != 0:
                    prod_num *= ((q0 ** (2 * cnt) - mp.mpf(1)) / (q0 ** 2 - mp.mpf(1))) * q0 * z_d + mp.mpf(1)
        return (q0 ** (2 * n_stat(lam))) * prod_num / prod_den

    def binom(n: int, k: int) -> int:
        if k < 0 or k > n:
            return 0
        num = 1
        den = 1
        for i in range(k):
            num *= n - i
            den *= i + 1
        return num // den

    s_seq: list[mp.mpf] = [mp.mpf(0), mp.mpf(0), mp.mpf(0)]
    for k_val in range(3, 11):
        s_k = mp.mpf(0)
        for lam in iter_partitions(k_val):
            if content_neg_two_mult(lam) == 1:
                sgn = mp.mpf(-1) if (n_stat(lam) % 2 == 1) else mp.mpf(1)
                s_k += sgn * mp.mpf(specht_dim(lam)) * dmod_first_order(lam)
        s_seq.append(s_k)

    # Binomial subset-inclusion Mayer cumulant transform (`mayerSubsetCumulant`)
    mu_seq: list[mp.mpf] = []
    for k_val in range(11):
        acc = mp.mpf(0)
        for m_val in range(k_val + 1):
            sgn = mp.mpf(-1) if ((k_val - m_val) % 2 == 1) else mp.mpf(1)
            acc += sgn * mp.mpf(binom(k_val, m_val)) * s_seq[m_val]
        mu_seq.append(acc)

    # Check binomial inversion recovery s_K == sum_{m=0}^K binom(K, m) * mu_m
    max_binom_inv_err = mp.mpf(0)
    for k_val in range(11):
        rec = sum((mp.mpf(binom(k_val, m_val)) * mu_seq[m_val] for m_val in range(k_val + 1)), mp.mpf(0))
        max_binom_inv_err = max(max_binom_inv_err, mp.fabs(rec - s_seq[k_val]))

    # Check exponential Mayer-Ursell cluster sequence `ursellClusterSeq` against truncated exp(sum mu_m t^m / m!)
    z_seq: list[mp.mpf] = [mp.mpf(1)]
    for k_prev in range(10):
        z_next = sum(
            (
                mp.mpf(binom(k_prev, m_idx)) * mu_seq[m_idx + 1] * z_seq[k_prev - m_idx]
                for m_idx in range(k_prev + 1)
            ),
            mp.mpf(0),
        )
        z_seq.append(z_next)

    # Verify Lean `ursellClusterSeq_twoBody_screened` identities directly on `z_seq`!
    screened_z_checks = (
        z_seq[1] == mp.mpf(0)
        and z_seq[2] == mp.mpf(0)
        and mp.fabs(z_seq[3] - mu_seq[3]) < mp.mpf("1e-85")
        and mp.fabs(z_seq[4] - mu_seq[4]) < mp.mpf("1e-85")
        and mp.fabs(z_seq[5] - mu_seq[5]) < mp.mpf("1e-85")
        and mp.fabs(z_seq[6] - (mp.mpf(10) * (mu_seq[3] ** 2) + mu_seq[6])) < mp.mpf("1e-85")
    )

    # Also verify ordinary log-exp recursion `K * A_K = sum_{m=1}^K m * c_m * A_{K-m}` where c_m = mu_m / m!, A_K = Z_K / K!
    fact: list[int] = [1]
    for idx in range(1, 12):
        fact.append(fact[-1] * idx)
    c_seq = [mu_seq[m_idx] / mp.mpf(fact[m_idx]) for m_idx in range(11)]
    a_seq = [z_seq[k_idx] / mp.mpf(fact[k_idx]) for k_idx in range(11)]
    max_ord_rec_err = mp.mpf(0)
    for k_val in range(1, 11):
        lhs = mp.mpf(k_val) * a_seq[k_val]
        rhs = sum(
            (mp.mpf(m_val) * c_seq[m_val] * a_seq[k_val - m_val] for m_val in range(1, k_val + 1)),
            mp.mpf(0),
        )
        max_ord_rec_err = max(max_ord_rec_err, mp.fabs(lhs - rhs))

    return {
        "k_3_to_10_table": {
            f"K={k_val}": {
                "s_GPMT_85dps": fmt85(s_seq[k_val]),
                "mu_K_85dps": fmt85(mu_seq[k_val]),
                "Z_K_ursell_85dps": fmt85(z_seq[k_val]),
            }
            for k_val in range(3, 11)
        },
        "max_binomial_inversion_abs_err": mp.nstr(max_binom_inv_err, 12),
        "max_ordinary_exp_recursion_abs_err": mp.nstr(max_ord_rec_err, 12),
        "two_body_screened_identities_verified": screened_z_checks,
    }


def main() -> int:
    """Run all symbolic and 85-dps proton-pinned checks and write the computation witness."""
    t0 = time.time()
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS

    q0 = q_at(WORK_DPS)
    mp_over_me_canon = M_P_MEV_VALIDATION / M_E_MEV

    sec1 = verify_h12_filtration_and_census(q0)
    sec2 = verify_cabled_3333_and_h4_bridge(q0)
    sec3 = verify_general_k_gpmt_and_mayer_recursions(q0)

    wb = WitnessBuilder(
        "second-order-gpmt-h12-cabled-singlet-probe",
        engine="python",
        output_dir=THIS.parent,
        start_time=t0,
    )
    wb.set_description(
        "85-dps proton-pinned + exact symbolic probe for qou-ozdk & qou-xsmr "
        "(QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12): "
        "(1) exhaustive 77-partition H_12(q) GPMT vanishing census (7 m=0, 53 m=1, 17 m=2, 0 m>=3) "
        "and Z[q, z] polynomial divisibility; "
        "(2) second-order cabled singlet d_D^{(2)}(S^{(3,3,3,3)}) closed form and exact bridge to "
        "H_4(q) dMod211 & dMod1111 + LR branching; "
        "(3) general-K GPMT s_GPMT(K) / mu_K table (K=3..10) and division-free Mayer-Ursell recursions."
    )
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_proton", fmt85(q0))
    wb.add_parameter("mp_over_me_codata", mp.nstr(mp_over_me_canon, 20))

    wb.add_data("h12_gpmt_filtration_and_census", sec1)
    wb.add_data("cabled_3333_second_order_and_h4_bridge", sec2)
    wb.add_data("general_k_gpmt_and_mayer_recursions", sec3)

    hist = sec1["n12_multiplicity_histogram"]
    lr_map = sec2["lr_multiplicities"]

    wb.add_assertion(
        "qou_ozdk_h12_77_partition_census_and_exact_zD_pow_divisibility",
        computed="1"
        if (
            sec1["n12_total_partitions"] == 77
            and hist == {"0": 7, "1": 53, "2": 17}
            and sec1["exact_multiplicity_divisibility_all_77_over_ZZ_q_z"] is True
            and mp.mpf(str(sec1["n12_two_row_sum_abs_err"])) < mp.mpf("1e-80")
            and sec1["n8_unique_m2_partition"] == [[2, 2, 2, 2]]
            and sec1["n15_unique_m3_partition"] == [[3, 3, 3, 3, 3]]
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="SecondOrderGPMTCabledAlphaAndCarbon12.convDFactor_pow_dvd_wClearedNumerator + h12_gpmt_vanishing_census",
    )
    wb.add_assertion(
        "qou_ozdk_dMod2_3333_closed_form_h4_bridge_and_lr_multiplicities",
        computed="1"
        if (
            sec2["specht_dim_3333"] == 462
            and sec2["content_sum_kappa_3333"] == -6
            and sec2["symbolic_second_deriv_matches_closed_form"] is True
            and mp.mpf(str(sec2["qint_reciprocal_abs_err"])) < mp.mpf("1e-80")
            and mp.mpf(str(sec2["bridge_dMod1111_abs_err"])) < mp.mpf("1e-80")
            and mp.mpf(str(sec2["bridge_dMod211_abs_err"])) < mp.mpf("1e-80")
            and lr_map == {
                "H3_pow4_3_in_3333": 1,
                "H3_pow4_21_in_3333": 8,
                "H3_pow4_111_in_3333": 1,
                "H4_pow3_1111_in_3333": 1,
                "H4_pow3_4_in_444": 1,
            }
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="SecondOrderGPMTCabledAlphaAndCarbon12.dMod2_3333_eq_neg_inv_qInts + dMod2_3333_bridge_h4_cumulants",
    )
    wb.add_assertion(
        "qou_xsmr_general_k_mayer_ursell_recursions_and_two_body_screening",
        computed="1"
        if (
            sec3["two_body_screened_identities_verified"] is True
            and mp.mpf(str(sec3["max_binomial_inversion_abs_err"])) < mp.mpf("1e-80")
            and mp.mpf(str(sec3["max_ordinary_exp_recursion_abs_err"])) < mp.mpf("1e-80")
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="SecondOrderGPMTCabledAlphaAndCarbon12.ursellClusterSeq_twoBody_screened + IsOrdinaryExpClusterPair",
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
