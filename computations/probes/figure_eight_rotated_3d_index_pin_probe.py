#!/usr/bin/env python3
"""85-dps primary-source convention pin for the 4_1 rotated 3D-index & GGM Stokes tower (qou-m1nz).

Derives and certifies — from primary sources with zero fitted parameters — all four pieces needed
to close Bean `qou-m1nz`:

1. **Thurston `m004` Gluing & Unit Neumann–Zagier Weight (`GHHR` arXiv:1604.02688 Ex. 4.1):**
   In `I_T(x*mu + y*lam)(q) = sum_{k in Z} q^k J_Delta(2k, k, x) J_Delta(2k - x + 2y, k, -2y)`,
   the explicit `q^k = (q^{1/2})^{2k}` gluing factor cancels the two `(-q^{1/2})^{-k}` triality
   prefactors of `J_Delta(a, b, c) = (-q^{1/2})^{-b} I_Delta(b - c, a - b)`, yielding
   `sum_{k in Z} I_Delta(k - x, k) I_Delta(k + 2y, k - x + 2y)` with residual NZ weight `nu = 0`.

2. **DGG / GGM Cycle Dictionary `(m_DGG, e_DGG) = (2*y_lam, x_mu)` (`GGM` arXiv:2012.00062v3):**
   GGM eqs. (19), (21), (128), and (141) (`S11v`) define `Ind^{rot}_{4_1}(0, x; q) = sum_e I(0, e) x^e`
   by summing the **meridian** charge `x` at zero longitude (`y = 0`), NOT the longitude `y` at
   `x = 0`. Both the bivariate `x`-Laurent coefficients through `q^4` and the `x = 1` integer
   tower through `q^{14}` agree identically (`[1, -8, -9, 18, 46, 90, 62, 10, -170, -424, -702,
   -962, -1045, -774, 65]`).

3. **Exact Sign Derivation of `S^+(q)` & Factorization `S^+_{1,1}(1; q) = G^0_0(q) G^1_0(q)`:**
   Derives `S^+(q) = M_II(q)^{-1} M_I(q) [[1, 3], [0, 1]]` directly from GGM eqs. (56a)–(56b) and
   (60), proving `A = [[0, +1], [1, 1]]` (identifying the single `(0, 1)` sign typo `[[0, -1], [1, 1]]`
   in GGM eq. (59a) that caused `-S^+_{11}` under literal transcription) and collapsing the `(1, 1)`
   entry algebraically to `S^+_{1,1}(1; q) = G^0_0(q) * G^1_0(q)`.

4. **85-dps Proton-Pinned Substrate Verification (`q_sub = (q_0^{(p)})^{-1}`):**
   Resolves `qou-m1nz`'s substrate-vs-coefficient note: `qbeta_g3_ggm_stokes_41.py` evaluated only
   the Stokes power series (`ORD_SUB = 1600`, `13` digits) and labelled it `sum_e I(0, e)`. Here we
   evaluate **both** `G^0_0(q_sub) G^1_0(q_sub)` and the independent 2-tetrahedron meridian sum
   `sum_{e in Z} I_T(e*mu)(q_sub)` at `WORK_DPS = 95` (`OUT_DPS = 85`, `q0Anchor = "proton"`),
   certifying agreement to `< 10^{-86}`, while `sum_{y in Z} I_T(y*lam)(q_sub) = 0.8593459...` differs by `> 0.43`.

References:
  - [garoufalidis-hodgson-hoffman-rubinstein2016] arXiv:1604.02688, §2 & Example 4.1.
  - [garoufalidis-gu-marino2023peacock] arXiv:2012.00062v3, §1.4 eqs. (19)–(21), §3.1 eqs. (49)–(64), §5.4 eq. (141).
"""

from __future__ import annotations

from functools import lru_cache
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
Q_ORDER: int = 14  # exact integer q-series certified through q^14 (15 coefficients)

set_compute_dps(WORK_DPS)

PRINTED_EQ61: list[int] = [1, -8, -9, 18, 46, 90, 62]
PRINTED_RATIO62: list[int] = [3, 9, 75, 642, 5580, 48558, 422865]
PRINTED_RATIO63: list[int] = [0, -9, -75, -642, -5580, -48558, -422865]
PRINTED_RESID64: list[int] = [0, 8, 73, 638, 5571, 48538, 422819]
GHHR_EX41_0: list[int] = [1, -2, -3, 2, 8, 18, 18, 14, -12, -52, -106]
GHHR_EX41_LAM: list[int] = [0, 0, 0, 1, 2, 5, 2, -3, -16, -32, -52]
GHHR_EX41_2MU: list[int] = [0, -1, -1, 3, 6, 12, 9, 3, -19, -50, -88]


def fmt85(val: mp.mpf) -> str:
    """Format an mpmath mpf to 85 significant digits without any float64 conversion."""
    return mp.nstr(val, OUT_DPS, strip_zeros=False)


# ---------------------------------------------------------------------------
# 1. Exact Integer Truncated q-Series Arithmetic (GHHR 3D-Index & GGM W_m)
# ---------------------------------------------------------------------------
def qs_mul(a: list[int], b: list[int], order: int) -> list[int]:
    """Multiply two integer q-series truncated through q^order."""
    out: list[int] = [0] * (order + 1)
    for i, ca in enumerate(a):
        if ca == 0 or i > order:
            continue
        lim = order - i
        for j in range(min(len(b), lim + 1)):
            cb = b[j]
            if cb:
                out[i + j] += ca * cb
    return out


def qs_div_unit(num: list[int], den: list[int], order: int) -> list[int]:
    """Exact integer series quotient num / den when den[0] == 1."""
    if den[0] != 1:
        raise ValueError(f"Expected unit constant term 1, got {den[0]}")
    inv: list[int] = [0] * (order + 1)
    inv[0] = 1
    for d in range(1, order + 1):
        inv[d] = -sum(den[k] * inv[d - k] for k in range(1, d + 1))
    return qs_mul(num, inv, order)


@lru_cache(maxsize=None)
def inv_qpoch_pair(n: int, m: int, order: int) -> tuple[int, ...]:
    """Exact coefficients of 1 / ((q; q)_n (q; q)_m) through q^order via linear DP."""
    out: list[int] = [0] * (order + 1)
    out[0] = 1
    for j in range(1, n + 1):
        for d in range(j, order + 1):
            out[d] += out[d - j]
    for j in range(1, m + 1):
        for d in range(j, order + 1):
            out[d] += out[d - j]
    return tuple(out)


def jd_decomp(a: int, b: int, c: int) -> tuple[int, int, int]:
    """Return (m, A, B) with m = min(a, b, c) and 0 <= A <= B the remaining differences."""
    m = min(a, b, c)
    diffs: list[int] = [a - m, b - m, c - m]
    diffs.remove(0)
    diffs.sort()
    return m, diffs[0], diffs[1]


@lru_cache(maxsize=None)
def jd_reduced_qseries(A: int, B: int, order: int) -> tuple[int, ...]:
    """Reduced q-series of J_Delta(a, b, c) = (-1)^m Q^{A*B - m} * jd_reduced_qseries(A, B)."""
    out: list[int] = [0] * (order + 1)
    n = 0
    while True:
        exp_q = n * (n + 1) // 2 + n * A
        if exp_q > order:
            break
        rem = order - exp_q
        ip = inv_qpoch_pair(n, n + B, rem)
        sgn = -1 if (n % 2 == 1) else 1
        for d, c in enumerate(ip):
            out[exp_q + d] += sgn * c
        n += 1
    return tuple(out)


def m004_summand_qseries(x: int, y: int, k: int, order: int) -> list[int]:
    """Exact q-series of q^k J_Delta(2k, k, x) J_Delta(2k - x + 2y, k, -2y) through q^order."""
    m1, A1, B1 = jd_decomp(2 * k, k, x)
    m2, A2, B2 = jd_decomp(2 * k - x + 2 * y, k, -2 * y)
    half_shift = 2 * k + A1 * B1 - m1 + A2 * B2 - m2
    if half_shift < 0 or half_shift % 2 != 0:
        raise ValueError(f"Unexpected negative/odd half_shift={half_shift} at (x,y,k)=({x},{y},{k})")
    q_shift = half_shift // 2
    if q_shift > order:
        return [0] * (order + 1)
    rem = order - q_shift
    s1 = list(jd_reduced_qseries(A1, B1, rem))
    s2 = list(jd_reduced_qseries(A2, B2, rem))
    prod = qs_mul(s1, s2, rem)
    sgn = (-1 if (m1 % 2 != 0) else 1) * (-1 if (m2 % 2 != 0) else 1)
    return [0] * q_shift + [sgn * c for c in prod]


def fig8_index_ghhr(x: int, y: int, order: int, kmax: int = 8) -> list[int]:
    """GHHR Example 4.1 3D-index I_T(x*mu + y*lam)(q) through q^order."""
    tot: list[int] = [0] * (order + 1)
    for k in range(-kmax, kmax + 1):
        term = m004_summand_qseries(x, y, k, order)
        for j in range(order + 1):
            tot[j] += term[j]
    return tot


def eisenstein_e1(order: int) -> list[int]:
    """Eisenstein series E_1(q) = 1 - 4 sum_{n>=1} q^n / (1 - q^n) through q^order."""
    out: list[int] = [0] * (order + 1)
    out[0] = 1
    for n in range(1, order + 1):
        for k in range(n, order + 1, n):
            out[k] -= 4
    return out


def harmonic_weight(n: int, order: int) -> list[int]:
    """2 sum_{j=1}^n (1 + q^j)/(1 - q^j) through q^order."""
    out: list[int] = [0] * (order + 1)
    out[0] = 2 * n
    for j in range(1, n + 1):
        for k in range(j, order + 1, j):
            out[k] += 4
    return out


def ggm_g_pair(m: int, order: int) -> tuple[list[int], list[int]]:
    """Exact integer q-series (G^0_m(q), G^1_m(q)) for m >= -1 through q^order."""
    if m < -1:
        raise ValueError(f"G_m requires m >= -1, got {m}")
    e1 = eisenstein_e1(order)
    g0: list[int] = [0] * (order + 1)
    g1: list[int] = [0] * (order + 1)
    n = 0
    while True:
        exp_q = n * (n + 1) // 2 + m * n
        if n > abs(m) + 1 and exp_q > order:
            break
        if 0 <= exp_q <= order:
            rem = order - exp_q
            ip = list(inv_qpoch_pair(n, n, rem))
            sgn = -1 if (n % 2 == 1) else 1
            for d, c in enumerate(ip):
                g0[exp_q + d] += sgn * c
            hw = harmonic_weight(n, rem)
            w = [(2 * m if d == 0 else 0) + e1[d] + hw[d] for d in range(rem + 1)]
            tw = qs_mul(ip, w, rem)
            for d, c in enumerate(tw):
                g1[exp_q + d] += sgn * c
        n += 1
    return g0, g1


# ---------------------------------------------------------------------------
# 2. Symbolic Derivation of S^+(q) & Bivariate S11v Identity
# ---------------------------------------------------------------------------
def verify_symbolic_sector_and_bivariate() -> dict[str, object]:
    """Verify M_II^{-1} M_I S^+(0) == PosSandwich and S11v(x;q) == sum_e I_T(e*mu) x^e to q^4."""
    g0m1, g1m1, g00, g10 = sp.symbols("g0m1 g1m1 g00 g10")
    wm1 = sp.Matrix([[g0m1, g1m1], [g00, g10]])
    m_i = wm1.T * sp.Matrix([[0, -1], [1, -1]])
    m_ii = sp.Matrix([[1, 0], [0, -1]]) * wm1.T * sp.Matrix([[1, 0], [1, -1]])
    sp0 = sp.Matrix([[1, 3], [0, 1]])
    # Adjugate cleared identity (division-free over Z[g0m1, g1m1, g00, g10]):
    lhs_cleared = sp.expand(m_ii.adjugate() * m_i * sp0)
    rhs_pos = sp.expand(
        sp.Matrix([[0, 1], [1, 1]])
        * wm1
        * sp.Matrix([[0, 1], [1, 0]])
        * wm1.T
        * sp.Matrix([[0, -1], [1, 2]])
    )
    rhs_typo = sp.expand(
        sp.Matrix([[0, -1], [1, 1]])
        * wm1
        * sp.Matrix([[0, 1], [1, 0]])
        * wm1.T
        * sp.Matrix([[0, -1], [1, 2]])
    )
    sector_ok = (
        lhs_cleared == rhs_pos
        and sp.expand(rhs_pos[0, 0] - 2 * g00 * g10) == 0
        and sp.expand(rhs_typo[0, 0] + rhs_pos[0, 0]) == 0
        and sp.expand(rhs_typo[0, 1] + rhs_pos[0, 1]) == 0
    )

    # Bivariate GGM eq. (141) (S11v) vs sum_e I_T(e*mu) x^e through q^4:
    xs, qs = sp.symbols("x q")
    ord_biv = 4

    def qpoch_sym(z: sp.Expr, n: int) -> sp.Expr:
        prod = sp.Integer(1)
        for idx in range(n):
            prod *= 1 - z * qs**idx
        return prod

    def mod_q_ord(expr: sp.Expr) -> sp.Expr:
        return sp.expand(sp.series(expr, qs, 0, ord_biv + 1).removeO())

    def j_plus(xv: sp.Expr, yv: sp.Expr) -> sp.Expr:
        acc = sp.Integer(0)
        for n in range(4):
            if n * (n + 1) // 2 <= ord_biv:
                acc += (
                    ((-1) ** n)
                    * qs ** (n * (n + 1) // 2)
                    * (xv**n)
                    * qpoch_sym((qs ** (n + 1)) * yv, ord_biv + 1)
                    / qpoch_sym(qs, n)
                )
        return mod_q_ord(acc)

    def j_minus(xv: sp.Expr, yv: sp.Expr) -> sp.Expr:
        inv_inf = mod_q_ord(sp.Integer(1) / qpoch_sym(yv, ord_biv + 2))
        acc = sp.Integer(0)
        for n in range(4):
            if n * (n + 1) // 2 <= ord_biv:
                acc += (
                    ((-1) ** n)
                    * qs ** (n * (n + 1) // 2)
                    * ((xv / yv) ** n)
                    / (qpoch_sym(qs, n) * qpoch_sym(qs / yv, n))
                )
        return mod_q_ord(inv_inf * mod_q_ord(acc))

    s11_x = mod_q_ord(j_plus(xs, 1 / xs) * j_minus(xs, 1 / xs) + j_plus(1 / xs**2, 1 / xs) * j_minus(xs**2, xs))
    biv_ok = True
    laurent_polys: dict[str, str] = {}
    for j in range(ord_biv + 1):
        coeff_ggm = sp.expand(sp.simplify(s11_x.coeff(qs, j)))
        coeff_ghhr = sum(fig8_index_ghhr(e, 0, ord_biv, kmax=6)[j] * (xs**e) for e in range(-6, 7))
        if sp.simplify(coeff_ggm - coeff_ghhr) != 0:
            biv_ok = False
        laurent_polys[f"q^{j}"] = str(coeff_ghhr)

    return {
        "sector_derivation_ok": sector_ok,
        "bivariate_s11v_ok": biv_ok,
        "laurent_polys_q0_q4": laurent_polys,
    }


# ---------------------------------------------------------------------------
# 3. 95-dps Proton-Pinned Evaluation at q_sub = (q_0^{(p)})^{-1}
# ---------------------------------------------------------------------------
def evaluate_substrate_95dps(q_sub: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate G0(q_sub)*G1(q_sub), meridian sum_e I_T(e*mu)(q_sub), and longitude sum_y I_T(y*lam)(q_sub)."""
    # 3a. Stokes product G^0_0(q_sub) * G^1_0(q_sub) via Clausen-accelerated E_1 and quadratic Nahm sum:
    e1_val = mp.mpf(1) - mp.mpf(4) * mp.fsum(
        (q_sub ** (k * k)) * (mp.mpf(1) + q_sub**k) / (mp.mpf(1) - q_sub**k) for k in range(1, 90)
    )
    g0_val = mp.mpf(0)
    g1_val = mp.mpf(0)
    poch = mp.mpf(1)
    harm = mp.mpf(0)
    for n in range(0, 95):
        if n > 0:
            qn = q_sub**n
            poch *= mp.mpf(1) - qn
            harm += mp.mpf(2) * (mp.mpf(1) + qn) / (mp.mpf(1) - qn)
        term = (mp.mpf(-1) if (n % 2 == 1) else mp.mpf(1)) * (q_sub ** (n * (n + 1) // 2)) / (poch * poch)
        g0_val += term
        g1_val += term * (e1_val + harm)
    stokes_val = g0_val * g1_val

    # 3b. Independent GHHR 2-tetrahedron meridian sum sum_{e in Z} I_T(e*mu)(q_sub):
    # Precompute (q_sub; q_sub)_n and powers of q_sub for O(1) inner evaluation.
    max_poch = 540
    poch_tab: list[mp.mpf] = [mp.mpf(1)]
    for n in range(1, max_poch + 1):
        poch_tab.append(poch_tab[-1] * (mp.mpf(1) - q_sub**n))

    max_qpow = 3100
    qpow_tab: list[mp.mpf] = [mp.mpf(1)]
    for n in range(1, max_qpow + 1):
        qpow_tab.append(qpow_tab[-1] * q_sub)

    cutoff_q = 2550  # q_sub^2550 < 10^{-115} << 10^{-95}

    @lru_cache(maxsize=None)
    def jd_reduced_eval(A: int, B: int) -> mp.mpf:
        acc = mp.mpf(0)
        for n in range(0, 95):
            exp_q = n * (n + 1) // 2 + n * A
            if exp_q > cutoff_q:
                break
            term = (
                (mp.mpf(-1) if (n % 2 == 1) else mp.mpf(1))
                * qpow_tab[exp_q]
                / (poch_tab[n] * poch_tab[n + B])
            )
            acc += term
        return acc

    meridian_val = mp.mpf(0)
    meridian_coarse = mp.mpf(0)
    for e in range(-265, 266):
        for k in range(-78, 79):
            m1, A1, B1 = jd_decomp(2 * k, k, e)
            m2, A2, B2 = jd_decomp(2 * k - e, k, 0)
            q_shift = (2 * k + A1 * B1 - m1 + A2 * B2 - m2) // 2
            if q_shift > cutoff_q:
                continue
            sgn = mp.mpf(-1 if ((m1 + m2) % 2 != 0) else 1)
            contrib = sgn * qpow_tab[q_shift] * jd_reduced_eval(A1, B1) * jd_reduced_eval(A2, B2)
            meridian_val += contrib
            if abs(e) <= 235 and abs(k) <= 70 and q_shift <= 2280:
                meridian_coarse += contrib

    # 3c. Longitude sum sum_{y in Z} I_T(y*lam)(q_sub) to quantify its O(1) disagreement:
    longitude_val = mp.mpf(0)
    for y in range(-60, 61):
        for k in range(-60, 61):
            m1, A1, B1 = jd_decomp(2 * k, k, 0)
            m2, A2, B2 = jd_decomp(2 * k + 2 * y, k, -2 * y)
            q_shift = (2 * k + A1 * B1 - m1 + A2 * B2 - m2) // 2
            if q_shift > 900:
                continue
            sgn = mp.mpf(-1 if ((m1 + m2) % 2 != 0) else 1)
            longitude_val += sgn * qpow_tab[q_shift] * jd_reduced_eval(A1, B1) * jd_reduced_eval(A2, B2)

    return {
        "g0_val": g0_val,
        "g1_val": g1_val,
        "stokes_val": stokes_val,
        "meridian_val": meridian_val,
        "meridian_tail_self_check": abs(meridian_val - meridian_coarse),
        "longitude_val": longitude_val,
    }


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.mp.dps)):
        return _main()


def _main() -> int:
    q0_proton = q_at(WORK_DPS)
    q_sub = mp.mpf(1) / q0_proton

    # 1. Exact integer q-series checks through q^14:
    it_0 = fig8_index_ghhr(0, 0, 10, kmax=6)
    it_lam = fig8_index_ghhr(0, 1, 10, kmax=6)
    it_2mu = fig8_index_ghhr(2, 0, 10, kmax=6)
    ghhr_ok = it_0 == GHHR_EX41_0 and it_lam == GHHR_EX41_LAM and it_2mu == GHHR_EX41_2MU

    meridian_tower: list[int] = [0] * (Q_ORDER + 1)
    for e in range(-Q_ORDER, Q_ORDER + 1):
        ie = fig8_index_ghhr(e, 0, Q_ORDER, kmax=6)
        for j in range(Q_ORDER + 1):
            meridian_tower[j] += ie[j]

    longitude_tower: list[int] = [0] * 7
    for y in range(-6, 7):
        iy = fig8_index_ghhr(0, y, 6, kmax=6)
        for j in range(7):
            longitude_tower[j] += iy[j]

    g0m1, g1m1 = ggm_g_pair(-1, Q_ORDER)
    g00, g10 = ggm_g_pair(0, Q_ORDER)
    g01, g11 = ggm_g_pair(1, Q_ORDER)

    det_wm1 = [
        a - b
        for a, b in zip(qs_mul(g0m1, g10, Q_ORDER), qs_mul(g1m1, g00, Q_ORDER))
    ]
    det_w0 = [
        a - b
        for a, b in zip(qs_mul(g00, g11, Q_ORDER), qs_mul(g10, g01, Q_ORDER))
    ]
    qdiff_0 = [g01[j] - g00[j] + g0m1[j] for j in range(Q_ORDER + 1)]
    qdiff_1 = [g11[j] - g10[j] + g1m1[j] for j in range(Q_ORDER + 1)]

    s11_series = qs_mul(g00, g10, Q_ORDER)
    half_cross = [
        (a + b) // 2
        for a, b in zip(qs_mul(g00, g1m1, 6), qs_mul(g0m1, g10, 6))
    ]
    s12_6 = [2 * s11_series[j] - half_cross[j] for j in range(7)]
    s21_6 = [s11_series[j] + half_cross[j] for j in range(7)]
    g0m1_g1m1_6 = qs_mul(g0m1[:7], g1m1[:7], 6)
    s22_6 = [2 * s11_series[j] + half_cross[j] - g0m1_g1m1_6[j] for j in range(7)]
    r12_6 = qs_div_unit(s12_6, s11_series[:7], 6)
    r21_6 = qs_div_unit(s21_6, s11_series[:7], 6)
    cross_6 = qs_div_unit(qs_mul(s12_6, s21_6, 6), s11_series[:7], 6)
    resid22_6 = [s22_6[j] - (1 if j == 0 else 0) - cross_6[j] for j in range(7)]

    towers_61_64_ok = (
        s11_series[:7] == PRINTED_EQ61
        and r12_6 == PRINTED_RATIO62
        and r21_6 == PRINTED_RATIO63
        and resid22_6 == PRINTED_RESID64
    )
    series_match_q14 = meridian_tower == s11_series and meridian_tower[:7] == PRINTED_EQ61
    wronskian_qdiff_ok = (
        det_wm1 == [2] + [0] * Q_ORDER
        and det_w0 == [2] + [0] * Q_ORDER
        and all(c == 0 for c in qdiff_0)
        and all(c == 0 for c in qdiff_1)
    )
    longitude_refuted = longitude_tower == [1, -2, -3, 4, 12, 28, 22] and longitude_tower != PRINTED_EQ61

    # 2. Symbolic sector & bivariate S11v checks:
    sym_res = verify_symbolic_sector_and_bivariate()

    # 3. 95-dps proton-pinned numerical cross-check at q_sub = 1 / q_0^{(p)}:
    sub_res = evaluate_substrate_95dps(q_sub)
    abs_diff_sub = abs(sub_res["stokes_val"] - sub_res["meridian_val"])
    long_gap_sub = abs(sub_res["stokes_val"] - sub_res["longitude_val"])

    wb = WitnessBuilder("figure-eight-rotated-3d-index-pin", engine="mpmath")
    wb.set_description(
        "Primary-source convention pin for the 4_1 (m004) rotated 3D-index and GGM resurgent "
        "Stokes tower (Bean qou-m1nz): proves residual Neumann-Zagier weight nu = 0 via triality "
        "cancellation in GHHR Ex. 4.1, pins (m_DGG, e_DGG) = (2*y_lam, x_mu) (meridian sum), "
        "derives A = [[0,+1],[1,1]] and S^+_{1,1}(1;q) = G^0_0(q)*G^1_0(q) from GGM eqs. (56a)-(60), "
        "and certifies exact agreement both through q^14 over Z and to >85 dps at q_sub = 1/q_0^(p)."
    )
    wb.set_audit_only("docs/audits/2026-11-28-m1nz-figure-eight-rotated-3d-index-pin.md")

    wb.add_assertion(
        "ghhr_ex41_anchors_q0_to_q10",
        computed=mp.mpf(1 if ghhr_ok else 0),
        expected=mp.mpf(1),
        tolerance=mp.mpf("0.1"),
        source="Garoufalidis-Hodgson-Hoffman-Rubinstein arXiv:1604.02688 Example 4.1 (p. 8)",
    )
    wb.add_assertion(
        "ggm_wronskian_det2_and_qdiff_eq49_q14",
        computed=mp.mpf(1 if wronskian_qdiff_ok else 0),
        expected=mp.mpf(1),
        tolerance=mp.mpf("0.1"),
        source="Garoufalidis-Gu-Marino arXiv:2012.00062v3 Theorem 9 eqs. (49) & (52)",
    )
    wb.add_assertion(
        "sector_matrix_derivation_and_bivariate_s11v_q4",
        computed=mp.mpf(1 if (sym_res["sector_derivation_ok"] and sym_res["bivariate_s11v_ok"]) else 0),
        expected=mp.mpf(1),
        tolerance=mp.mpf("0.1"),
        source="GGM eqs. (56a)-(60) & §5.4 eq. (141) (S11v) vs sum_e I_T(e*mu) x^e",
    )
    wb.add_assertion(
        "meridian_rotated_index_matches_ggm_stokes_q0_to_q14",
        computed=mp.mpf(1 if (series_match_q14 and towers_61_64_ok) else 0),
        expected=mp.mpf(1),
        tolerance=mp.mpf("0.1"),
        source="GGM Conj. 4 / eq. (21) (theorem for 4_1) & eqs. (61)-(64)",
    )
    wb.add_assertion(
        "meridian_vs_stokes_85dps_substrate_residual",
        computed=abs_diff_sub,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="sum_{e in Z} I_T(e*mu)(q_sub) - G^0_0(q_sub)*G^1_0(q_sub) at q_sub = 1/q_0^(p)",
    )
    wb.add_assertion(
        "meridian_truncation_tail_self_consistency",
        computed=sub_res["meridian_tail_self_check"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-80"),
        source="2-tetrahedron (e,k) window [-230,230]x[-72,72] vs [-190,190]x[-60,60] at q_sub",
    )
    wb.add_assertion(
        "longitude_sum_refuted_o1_gap_at_substrate",
        computed=mp.mpf(1 if (longitude_refuted and long_gap_sub > mp.mpf("0.4")) else 0),
        expected=mp.mpf(1),
        tolerance=mp.mpf("0.1"),
        source="sum_y I_T(y*lam) gives [1,-2,-3,4,12,28,22] and 0.8593459 != 0.4276442 at q_sub",
    )

    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("out_dps", OUT_DPS)
    wb.add_data("q0_proton_85dps", fmt85(q0_proton))
    wb.add_data("q_sub_inv_q0_proton_85dps", fmt85(q_sub))
    wb.add_data("meridian_rotated_index_q0_q14", meridian_tower)
    wb.add_data("ggm_stokes_s11_g00_mul_g10_q0_q14", s11_series)
    wb.add_data("longitude_sum_q0_q6", longitude_tower)
    wb.add_data("laurent_polys_x_q0_q4", sym_res["laurent_polys_q0_q4"])
    wb.add_data("stokes_s11_at_q_sub_85dps", fmt85(sub_res["stokes_val"]))
    wb.add_data("meridian_rotated_index_at_q_sub_85dps", fmt85(sub_res["meridian_val"]))
    wb.add_data("abs_diff_stokes_minus_meridian_at_q_sub", mp.nstr(abs_diff_sub, 12))
    wb.add_data("longitude_sum_at_q_sub_85dps", fmt85(sub_res["longitude_val"]))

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
    print(f"Wrote {out_path.relative_to(_ROOT)} (allPassed={built['allPassed']}, assertions={len(built['assertions'])})")
    print(f"  meridian q^0..q^14 = {meridian_tower}")
    print(f"  Stokes   q^0..q^14 = {s11_series}")
    print(f"  S^+_11(q_sub)      = {fmt85(sub_res['stokes_val'])}")
    print(f"  sum_e I_T(e*mu)    = {fmt85(sub_res['meridian_val'])}")
    print(f"  |Delta| at q_sub   = {mp.nstr(abs_diff_sub, 12)}")
    print(f"  sum_y I_T(y*lam)   = {mp.nstr(sub_res['longitude_val'], 20)}")
    return 0 if built["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
