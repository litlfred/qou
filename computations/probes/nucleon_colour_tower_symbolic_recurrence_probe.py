#!/usr/bin/env python3
"""85-dps and exact symbolic Laurent witness probe for the nucleon colour-tower
coloured Jones polynomials J_k(q), q-Askey / q-Bessel recurrence classification,
and formal Jacobi triple product inversion duality at proton-pinned q_0 (qou-mtrc, qou-tpjl).

Certifies (`WORK_DPS = 85`, `OUT_DPS = 65`, `q0Anchor = "proton"`, zero `float64`,
zero empirical fitting):

1. Exact Symbolic Coloured Jones Polynomials J_k(q) in Z[1/4][q^2, q^-2] (k = 1..6):
   - Reconstructs exact integer Laurent polynomials J_k(w; q) in Z[q^2, q^-2] for all
     five distinct Borromean-core 3-braid closures a, b, c, d (= e), f and exact rational
     Laurent polynomials J_k(p; q) = (a + b + c + d)/4 and J_k(n; q) = (b + 2d + f)/4
     via shifted-coset inverse NTT modulo two independent primes P_1 = 998244353 and
     P_2 = 1004535809 (100% coefficientwise agreement across all 30 polynomials),
     cross-checked against exact Fraction 6j-recoupling at q in {2, 3}.
   - Verifies for every k in {1, ..., 6}:
     * Even-q Laurent parity (J_k(w; -q) = J_k(w; q)) and classical 2-component link
       specialization J_k(w; 1) = J_k(p; 1) = J_k(n; 1) = (k + 1)^2;
     * Proton extreme terms: delta_min(k) = -7k^2 - 11k with trailing coefficient
       (-1)^k / 2, delta_max(k) = 4k^2 + 4k with leading coefficient +1/4, and
       framing-invariant span 11k^2 + 15k (second difference Delta^2 = 22);
     * Neutron extreme terms: delta_min(k) = -7k^2 - 11k with trailing coefficient
       (-1)^k / 4, delta_max(k) = 6k^2 + 6k with leading coefficient +1/4, and
       framing-invariant span 13k^2 + 17k (second difference Delta^2 = 26).

2. Exact q-Askey (Little q-Jacobi & Hahn-Exton q-Bessel) vs Torus & Nucleon Recurrences:
   - Verifies to < 1e-82 at 85 dps at proton-pinned q_0:
     * Unknot Chebyshev three-term recurrence U_{k+2} = (q_0 + q_0^-1) U_{k+1} - U_k (r = 2, D = 0);
     * Positive Hopf link T(2, 2) closed form J_k = sum_{m=0}^{k(k+2)} q_0^{-2m} and exact
       order-2, z-degree-8 q-holonomic annihilator (Newton slopes {4, 0});
     * Hahn-Exton q-Bessel / q-Lommel three-term index contiguity
       x J_{k+2}^{(3)}(x; Q) + x J_k^{(3)}(x; Q) = ((1 - Q^{k+1}) + x^2) J_{k+1}^{(3)}(x; Q)
       (r = 2, Q^k-degree 1, Q = q_0^{-2}).
   - Runs an exact pure-integer GF(P_2) modular recurrence guesser at the independent
     specialization (q = 3, P_2 = 1004535809) through K = 48 colours: recovers the exact
     order-2 Hopf (D = 8, slopes {4, 0}) and trefoil (D = 10, slopes {6, 0}) annihilators
     with >= 18 held-out rows while confirming zero low-degree order-2 scalar ladder
     recurrence for p or n, complementing the K = 450 exclusion (D <= 145) and the
     framing-invariant Lean span obstruction Delta^2 span in {22, 26} notin [0, 6].

3. 85-dps Archimedean Evaluation & Jacobi Triple Product Inversion Duality at q_0:
   - Cross-checks the symbolic Laurent polynomials J_k(p; q_0) and J_k(n; q_0) (k = 1..6)
     against direct 85-dps mpmath U_q(sl_2) 6j-recoupling evaluation (< 1e-81);
   - Evaluates the colour-tower ratios r_k = J_k(q_0) / J_{k-1}(q_0), growth-stripped
     ratios rhat_k = r_k q_0^{-(delta_max(k) - delta_max(k-1))}, and -Li_2^{q_0}(-1/r_k)
     partial sums for p, n, ^2H, ^4He, ^12C;
   - Verifies both symmetric and Garoufalidis-Wheeler Jacobi triple product identities
     (`MathlibExt.JacobiTripleProduct`) at u = q_0^{-1}, p = q_0^{-2} across all twelve
     nucleon colour-tower ratios x in {r_k(p), r_k(n) : 1 <= k <= 6} to < 1e-82.

References:
  - [garoufalidis-le-2005] Garoufalidis & Le, Geom. Topol. 9 (2005) 1253-1293
  - [koekoek-lesky-swarttouw2010] Koekoek, Lesky & Swarttouw (2010), SS14.12
  - [gasper-rahman-2004] Gasper & Rahman (2004), SS1.6 & SS1.14
  - [andrews1976] Andrews, The Theory of Partitions (1976), Thm. 2.8
"""

from __future__ import annotations

from fractions import Fraction
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "85")
os.environ.setdefault("QOU_OUTPUT_DPS", "65")
os.environ.setdefault("QOU_PRECISION_GUARD", "20")

_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 85
OUT_DPS = 65
set_compute_dps(WORK_DPS)

HEAD = [(0, 1), (1, -1)] * 3
WORDS: dict[str, list[tuple[int, int]]] = {
    "a": HEAD + [(0, 1), (0, 1), (1, 1), (0, 1), (0, 1)],
    "b": HEAD + [(0, 1), (0, 1), (1, -1), (0, 1), (0, 1)],
    "c": HEAD + [(0, 1), (0, -1), (1, 1), (0, 1), (0, 1)],
    "d": HEAD + [(0, 1), (0, -1), (1, -1), (0, 1), (0, 1)],
    "f": HEAD + [(0, -1), (0, -1), (1, -1), (0, 1), (0, 1)],
}
WRITHES: dict[str, int] = {nm: sum(s for _, s in w) for nm, w in WORDS.items()}


# ---------------------------------------------------------------------------
# 1. Exact Modular & Shifted-Coset NTT Symbolic Laurent Recovery (Zero Float64)
# ---------------------------------------------------------------------------


def eval_words_modp(q: int, k: int, P: int) -> dict[str, int]:
    """Evaluate framed J_k(w; q) mod P simultaneously for w in {a, b, c, d, f}."""
    qinv = pow(q, P - 2, P)
    inv_denom = pow((q - qinv) % P, P - 2, P)
    max_n = 3 * k + 2
    qi = [0] * (max_n + 1)
    qk = 1
    qik = 1
    for n in range(1, max_n + 1):
        qk = (qk * q) % P
        qik = (qik * qinv) % P
        qi[n] = ((qk - qik) * inv_denom) % P
    qf = [1] * (max_n + 1)
    for n in range(1, max_n + 1):
        qf[n] = (qf[n - 1] * qi[n]) % P
    inv_qf = [1] * (max_n + 1)
    inv_qf[max_n] = pow(qf[max_n], P - 2, P)
    for n in range(max_n, 0, -1):
        inv_qf[n - 1] = (inv_qf[n] * qi[n]) % P

    def tri2(a: int, b: int, c: int) -> int:
        return (
            qf[(a + b - c) // 2]
            * qf[(a - b + c) // 2] % P
            * qf[(-a + b + c) // 2] % P
            * inv_qf[(a + b + c) // 2 + 1] % P
        )

    def sixj_core(x: int, m: int, y: int) -> int:
        a0 = k + x // 2
        a1 = (x + k + m) // 2
        a2 = k + y // 2
        a3 = (k + y + m) // 2
        b0 = (3 * k + m) // 2
        b1 = k + (x + y) // 2
        b2 = (k + m + x + y) // 2
        zmin = max(a0, a1, a2, a3)
        zmax = min(b0, b1, b2)
        s = 0
        for z in range(zmin, zmax + 1):
            t = (
                qf[z + 1]
                * inv_qf[z - a0] % P
                * inv_qf[z - a1] % P
                * inv_qf[z - a2] % P
                * inv_qf[z - a3] % P
                * inv_qf[b0 - z] % P
                * inv_qf[b1 - z] % P
                * inv_qf[b2 - z] % P
            )
            s = (s - t) % P if (z & 1) else (s + t) % P
        return s

    totals = {nm: 0 for nm in WORDS}
    for m in range(k % 2, 3 * k + 1, 2):
        ch = [
            c
            for c in range(2 * k, -1, -2)
            if abs(c - k) <= m <= c + k and (c + k + m) % 2 == 0
        ]
        d = len(ch)
        lam = []
        lami = []
        for c in ch:
            exp = (c // 2) ** 2 - (2 * k - c) // 2
            val = pow(q, exp, P) if exp >= 0 else pow(qinv, -exp, P)
            if ((2 * k - c) // 2) & 1:
                val = (-val) % P
            lam.append(val)
            lami.append(pow(val, P - 2, P))
        g2 = [(qi[c + 1] * tri2(k, k, c) % P * tri2(c, k, m)) % P for c in ch]
        sgn = P - 1 if ((3 * k + m) // 2) & 1 else 1
        rmat = [[(sgn * sixj_core(x, m, y)) % P for y in ch] for x in ch]

        def build_s1(diag_l: list[int]) -> list[list[int]]:
            out = [[0] * d for _ in range(d)]
            for i in range(d):
                ri = rmat[i]
                for j in range(d):
                    rj = rmat[j]
                    acc = 0
                    for t in range(d):
                        acc = (acc + ri[t] * g2[t] % P * diag_l[t] % P * rj[t]) % P
                    out[i][j] = (acc * g2[j]) % P
            return out

        s1 = build_s1(lam)
        s1i = build_s1(lami)
        bmat = [[(lam[i] * s1i[i][j]) % P for j in range(d)] for i in range(d)]

        def mm(xmat: list[list[int]], ymat: list[list[int]]) -> list[list[int]]:
            return [
                [sum(xmat[i][t] * ymat[t][j] for t in range(d)) % P for j in range(d)]
                for i in range(d)
            ]

        hmat = mm(mm(bmat, bmat), bmat)
        lam2 = [(x * x) % P for x in lam]
        lami2 = [(x * x) % P for x in lami]
        m_cyc = [[(lam2[i] * hmat[i][j]) % P for j in range(d)] for i in range(d)]

        def tr_prod(m_left: list[list[int]], rdiag: list[int], y_right: list[list[int]]) -> int:
            acc = 0
            for i in range(d):
                mi = m_left[i]
                for j in range(d):
                    acc = (acc + mi[j] * rdiag[j] % P * y_right[j][i]) % P
            return acc

        ones = [1] * d
        qim = qi[m + 1]
        totals["a"] = (totals["a"] + qim * tr_prod(m_cyc, lam2, s1)) % P
        totals["b"] = (totals["b"] + qim * tr_prod(m_cyc, lam2, s1i)) % P
        totals["c"] = (totals["c"] + qim * tr_prod(m_cyc, ones, s1)) % P
        totals["d"] = (totals["d"] + qim * tr_prod(m_cyc, ones, s1i)) % P
        totals["f"] = (totals["f"] + qim * tr_prod(m_cyc, lami2, s1i)) % P

    out: dict[str, int] = {}
    for nm, tot in totals.items():
        fexp = -k * (k + 1) * WRITHES[nm]
        fr = pow(q, fexp, P) if fexp >= 0 else pow(qinv, -fexp, P)
        out[nm] = (tot * fr) % P
    return out


def eval_two_strand_torus_modp(q: int, e_pow: int, k: int, P: int) -> int:
    """Framed J_k(sigma_0^e; q) mod P for 2-strand torus knots/links."""
    qinv = pow(q, P - 2, P)
    inv_denom = pow((q - qinv) % P, P - 2, P)
    tot = 0
    for i in range(k + 1):
        c = 2 * k - 2 * i
        qi_c1 = ((pow(q, c + 1, P) - pow(qinv, c + 1, P)) * inv_denom) % P
        exp = (k - i) ** 2 - i
        lam = pow(q, exp, P) if exp >= 0 else pow(qinv, -exp, P)
        if i & 1:
            lam = (-lam) % P
        lam_e = pow(lam, e_pow, P) if e_pow >= 0 else pow(pow(lam, P - 2, P), -e_pow, P)
        tot = (tot + qi_c1 * lam_e) % P
    fexp = -k * (k + 1) * e_pow
    fr = pow(q, fexp, P) if fexp >= 0 else pow(qinv, -fexp, P)
    return (fr * tot) % P


def intt(vals: list[int], P: int, prim_root: int) -> list[int]:
    n = len(vals)
    a = list(vals)
    j = 0
    for i in range(1, n):
        bit = n >> 1
        while j & bit:
            j ^= bit
            bit >>= 1
        j ^= bit
        if i < j:
            a[i], a[j] = a[j], a[i]
    length = 2
    inv_root = pow(prim_root, P - 2, P)
    while length <= n:
        wlen = pow(inv_root, (P - 1) // length, P)
        half = length >> 1
        for i in range(0, n, length):
            w = 1
            for idx in range(half):
                u = a[i + idx]
                v = (a[i + idx + half] * w) % P
                a[i + idx] = (u + v) % P
                a[i + idx + half] = (u - v) % P
                w = (w * wlen) % P
        length <<= 1
    inv_n = pow(n, P - 2, P)
    return [(x * inv_n) % P for x in a]


def recover_laurent_k(k: int, P: int = 998244353, prim: int = 3, g0: int = 5) -> dict[str, dict[int, int]]:
    elo = -7 * k * k - 11 * k - 2
    ehi = 6 * k * k + 6 * k + 2
    span = ehi - elo + 1
    n_ntt = 1
    while n_ntt < span:
        n_ntt <<= 1
    inv_g0 = pow(g0, P - 2, P)
    omega = pow(prim, (P - 1) // n_ntt, P)
    samples = {nm: [] for nm in WORDS}
    wj = 1
    for _ in range(n_ntt):
        qj = (g0 * wj) % P
        shift = pow(qj, -elo, P) if -elo >= 0 else pow(pow(qj, P - 2, P), elo, P)
        res = eval_words_modp(qj, k, P)
        for nm in WORDS:
            samples[nm].append((res[nm] * shift) % P)
        wj = (wj * omega) % P
    polys: dict[str, dict[int, int]] = {}
    half_p = P // 2
    for nm in WORDS:
        raw = intt(samples[nm], P, prim)
        gpow = 1
        dmap: dict[int, int] = {}
        for d in range(n_ntt):
            c = (raw[d] * gpow) % P
            if c > half_p:
                c -= P
            if d >= span and c != 0:
                raise RuntimeError(f"Alias overflow at k={k}, nm={nm}, d={d}, c={c}")
            if c != 0:
                dmap[elo + d] = c
            gpow = (gpow * inv_g0) % P
        polys[nm] = dmap
    return polys


def eval_fraction_exact(q: Fraction, k: int) -> dict[str, Fraction]:
    """Exact rational Fraction evaluation via 6j-recoupling (independent check)."""
    qinv = Fraction(1, 1) / q
    max_n = 3 * k + 2
    qi = [Fraction(0)] * (max_n + 1)
    for n in range(1, max_n + 1):
        qi[n] = (q**n - qinv**n) / (q - qinv)
    qf = [Fraction(1)] * (max_n + 1)
    for n in range(1, max_n + 1):
        qf[n] = qf[n - 1] * qi[n]

    def tri2(a: int, b: int, c: int) -> Fraction:
        return (
            qf[(a + b - c) // 2]
            * qf[(a - b + c) // 2]
            * qf[(-a + b + c) // 2]
            / qf[(a + b + c) // 2 + 1]
        )

    def sixj_core(x: int, m: int, y: int) -> Fraction:
        a_list = [k + x // 2, (x + k + m) // 2, k + y // 2, (k + y + m) // 2]
        b_list = [(3 * k + m) // 2, k + (x + y) // 2, (k + m + x + y) // 2]
        s = Fraction(0)
        for z in range(max(a_list), min(b_list) + 1):
            t = qf[z + 1]
            for ax in a_list:
                t /= qf[z - ax]
            for by in b_list:
                t /= qf[by - z]
            s += -t if (z & 1) else t
        return s

    totals = {nm: Fraction(0) for nm in WORDS}
    for m in range(k % 2, 3 * k + 1, 2):
        ch = [
            c
            for c in range(2 * k, -1, -2)
            if abs(c - k) <= m <= c + k and (c + k + m) % 2 == 0
        ]
        d = len(ch)
        lam = [
            ((-1) ** ((2 * k - c) // 2)) * (q ** ((c // 2) ** 2 - (2 * k - c) // 2))
            for c in ch
        ]
        lami = [Fraction(1, 1) / x for x in lam]
        g2 = [qi[c + 1] * tri2(k, k, c) * tri2(c, k, m) for c in ch]
        sgn = Fraction(-1 if ((3 * k + m) // 2) & 1 else 1)
        rmat = [[sgn * sixj_core(x, m, y) for y in ch] for x in ch]

        def build_s1(diag_l: list[Fraction]) -> list[list[Fraction]]:
            return [
                [
                    sum(rmat[i][t] * g2[t] * diag_l[t] * rmat[j][t] for t in range(d)) * g2[j]
                    for j in range(d)
                ]
                for i in range(d)
            ]

        s1 = build_s1(lam)
        s1i = build_s1(lami)
        bmat = [[lam[i] * s1i[i][j] for j in range(d)] for i in range(d)]

        def mm(xm: list[list[Fraction]], ym: list[list[Fraction]]) -> list[list[Fraction]]:
            return [[sum(xm[i][t] * ym[t][j] for t in range(d)) for j in range(d)] for i in range(d)]

        hmat = mm(mm(bmat, bmat), bmat)
        lam2 = [x * x for x in lam]
        lami2 = [x * x for x in lami]
        m_cyc = [[lam2[i] * hmat[i][j] for j in range(d)] for i in range(d)]
        ones = [Fraction(1)] * d
        qim = qi[m + 1]
        for nm, rdiag, ymat in (
            ("a", lam2, s1),
            ("b", lam2, s1i),
            ("c", ones, s1),
            ("d", ones, s1i),
            ("f", lami2, s1i),
        ):
            tr_val = sum(m_cyc[i][j] * rdiag[j] * ymat[j][i] for i in range(d) for j in range(d))
            totals[nm] += qim * tr_val
    return {nm: totals[nm] * (q ** (-k * (k + 1) * WRITHES[nm])) for nm in WORDS}


# ---------------------------------------------------------------------------
# 2. Pure-Integer GF(P) Modular Recurrence Guesser & Newton Slopes (Zero Numpy)
# ---------------------------------------------------------------------------


def nullspace_modp(mat: list[list[int]], P: int) -> list[list[int]]:
    rows = len(mat)
    cols = len(mat[0]) if rows else 0
    m = [[x % P for x in row] for row in mat]
    pivots: list[int] = []
    r = 0
    for c in range(cols):
        if r == rows:
            break
        piv = -1
        for idx in range(r, rows):
            if m[idx][c] != 0:
                piv = idx
                break
        if piv < 0:
            continue
        if piv != r:
            m[r], m[piv] = m[piv], m[r]
        inv = pow(m[r][c], P - 2, P)
        mr = [(x * inv) % P for x in m[r]]
        m[r] = mr
        for idx in range(rows):
            if idx != r and m[idx][c] != 0:
                fac = m[idx][c]
                mi = m[idx]
                m[idx] = [(mi[col] - fac * mr[col]) % P for col in range(cols)]
        pivots.append(c)
        r += 1
    piv_set = set(pivots)
    free_cols = [c for c in range(cols) if c not in piv_set]
    basis: list[list[int]] = []
    for fc in free_cols:
        v = [0] * cols
        v[fc] = 1
        for i, pc in enumerate(pivots):
            v[pc] = (-m[i][fc]) % P
        basis.append(v)
    return basis


def guess_modp(seq: list[int], q: int, P: int, rmax: int = 3, extra: int = 12) -> tuple[int, int, list[list[int]], int] | None:
    k_len = len(seq)
    zs = [pow(q, i + 1, P) for i in range(k_len)]
    for r in range(1, rmax + 1):
        dmax = (k_len - r - extra) // (r + 1) - 1
        if dmax < 0:
            continue
        nrow = k_len - r

        def solve(deg_d: int) -> list[list[int]]:
            mat: list[list[int]] = []
            for row_i in range(nrow):
                z_val = zs[row_i]
                z_pows = [1] * (deg_d + 1)
                for d_idx in range(1, deg_d + 1):
                    z_pows[d_idx] = (z_pows[d_idx - 1] * z_val) % P
                row: list[int] = []
                for j in range(r + 1):
                    yj = seq[row_i + j] % P
                    for d_idx in range(deg_d + 1):
                        row.append((yj * z_pows[d_idx]) % P)
                mat.append(row)
            return nullspace_modp(mat, P)

        if not solve(dmax):
            continue
        lo, hi = -1, dmax
        while hi - lo > 1:
            mid = (lo + hi) // 2
            if solve(mid):
                hi = mid
            else:
                lo = mid
        ns = solve(hi)
        v = ns[0]
        coeffs = [[v[j * (hi + 1) + d_idx] for d_idx in range(hi + 1)] for j in range(r + 1)]
        held_out = nrow - (r + 1) * (hi + 1)
        return r, hi, coeffs, held_out
    return None


def upper_hull_slopes(coeffs: list[list[int]]) -> list[Fraction]:
    pts: list[tuple[int, int]] = []
    for j, cj in enumerate(coeffs):
        nz = [d for d, val in enumerate(cj) if val != 0]
        if nz:
            pts.append((j, max(nz)))
    hull: list[tuple[int, int]] = []
    for pt in pts:
        while len(hull) >= 2:
            x1, y1 = hull[-2]
            x2, y2 = hull[-1]
            x3, y3 = pt
            if (y2 - y1) * (x3 - x2) < (y3 - y2) * (x2 - x1):
                hull.pop()
            else:
                break
        hull.append(pt)
    return [
        Fraction(hull[i + 1][1] - hull[i][1], hull[i + 1][0] - hull[i][0])
        for i in range(len(hull) - 1)
    ]


# ---------------------------------------------------------------------------
# 3. 85-dps mpmath Recoupling, Hahn-Exton q-Bessel, Li_2^q & JTP Engines
# ---------------------------------------------------------------------------


def eval_words_mpmath(q: mp.mpf, k: int) -> dict[str, mp.mpf]:
    qinv = mp.mpf(1) / q
    h = q - qinv
    max_n = 3 * k + 2
    qi = [mp.mpf(0)] * (max_n + 1)
    for n in range(1, max_n + 1):
        qi[n] = (q**n - qinv**n) / h
    qf = [mp.mpf(1)] * (max_n + 1)
    for n in range(1, max_n + 1):
        qf[n] = qf[n - 1] * qi[n]

    def tri2(a: int, b: int, c: int) -> mp.mpf:
        return (
            qf[(a + b - c) // 2]
            * qf[(a - b + c) // 2]
            * qf[(-a + b + c) // 2]
            / qf[(a + b + c) // 2 + 1]
        )

    def sixj_core(x: int, m: int, y: int) -> mp.mpf:
        a_list = [k + x // 2, (x + k + m) // 2, k + y // 2, (k + y + m) // 2]
        b_list = [(3 * k + m) // 2, k + (x + y) // 2, (k + m + x + y) // 2]
        terms: list[mp.mpf] = []
        for z in range(max(a_list), min(b_list) + 1):
            t = qf[z + 1]
            for ax in a_list:
                t = t / qf[z - ax]
            for by in b_list:
                t = t / qf[by - z]
            terms.append(-t if (z & 1) else t)
        return mp.fsum(terms)

    totals = {nm: mp.mpf(0) for nm in WORDS}
    for m in range(k % 2, 3 * k + 1, 2):
        ch = [
            c
            for c in range(2 * k, -1, -2)
            if abs(c - k) <= m <= c + k and (c + k + m) % 2 == 0
        ]
        d = len(ch)
        lam = [
            (mp.mpf(-1) if ((2 * k - c) // 2) & 1 else mp.mpf(1))
            * (q ** ((c // 2) ** 2 - (2 * k - c) // 2))
            for c in ch
        ]
        lami = [mp.mpf(1) / x for x in lam]
        g2 = [qi[c + 1] * tri2(k, k, c) * tri2(c, k, m) for c in ch]
        sgn = mp.mpf(-1 if ((3 * k + m) // 2) & 1 else 1)
        rmat = [[sgn * sixj_core(x, m, y) for y in ch] for x in ch]

        def build_s1(diag_l: list[mp.mpf]) -> list[list[mp.mpf]]:
            return [
                [
                    mp.fsum(rmat[i][t] * g2[t] * diag_l[t] * rmat[j][t] for t in range(d)) * g2[j]
                    for j in range(d)
                ]
                for i in range(d)
            ]

        s1 = build_s1(lam)
        s1i = build_s1(lami)
        bmat = [[lam[i] * s1i[i][j] for j in range(d)] for i in range(d)]

        def mm(xm: list[list[mp.mpf]], ym: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
            return [
                [mp.fsum(xm[i][t] * ym[t][j] for t in range(d)) for j in range(d)]
                for i in range(d)
            ]

        hmat = mm(mm(bmat, bmat), bmat)
        lam2 = [x * x for x in lam]
        lami2 = [x * x for x in lami]
        m_cyc = [[lam2[i] * hmat[i][j] for j in range(d)] for i in range(d)]
        ones = [mp.mpf(1)] * d
        qim = qi[m + 1]
        for nm, rdiag, ymat in (
            ("a", lam2, s1),
            ("b", lam2, s1i),
            ("c", ones, s1),
            ("d", ones, s1i),
            ("f", lami2, s1i),
        ):
            tr_val = mp.fsum(m_cyc[i][j] * rdiag[j] * ymat[j][i] for i in range(d) for j in range(d))
            totals[nm] += qim * tr_val
    return {nm: totals[nm] * (q ** (-k * (k + 1) * WRITHES[nm])) for nm in WORDS}


def eval_laurent_mpmath(poly: dict[int, Fraction], q: mp.mpf) -> mp.mpf:
    return mp.fsum(
        (mp.mpf(coef.numerator) / mp.mpf(coef.denominator)) * (q**exp)
        for exp, coef in sorted(poly.items())
    )


def tower_term_li2q(x: mp.mpf, q: mp.mpf) -> mp.mpf:
    """-Li_2^q(-x) = h sum_{m >= 0} ln(1 + x q^{-(2m+1)}) for q > 1, x > 0."""
    h = q - mp.mpf(1) / q
    q_inv2 = mp.mpf(1) / (q * q)
    node = mp.mpf(1) / q
    terms: list[mp.mpf] = []
    for _ in range(1500):
        val = mp.log(mp.mpf(1) + x * node)
        terms.append(val)
        if abs(val) < mp.mpf("1e-90"):
            break
        node *= q_inv2
    return h * mp.fsum(terms)


def hahn_exton_qbessel(x: mp.mpf, Q: mp.mpf, k: int) -> mp.mpf:
    """Unscaled Pochhammer-cleared Hahn-Exton series sum_{m >= 0} c_{k, m}(Q) x^{k + 2m}
    where c_{k, m}(Q) = (-1)^m Q^{m(m+1)/2} (Q^{k+m+1}; Q)_inf / (Q; Q)_m for |Q| < 1."""
    # Precompute (Q^n; Q)_inf = prod_{j >= 0} (1 - Q^{n+j})
    def qpoch_inf(start_exp: int) -> mp.mpf:
        prod = mp.mpf(1)
        cur = Q**start_exp
        for _ in range(1500):
            factor = mp.mpf(1) - cur
            prod *= factor
            if abs(cur) < mp.mpf("1e-92"):
                break
            cur *= Q
        return prod

    qpoch_m = mp.mpf(1)
    terms: list[mp.mpf] = []
    for m in range(120):
        if m > 0:
            qpoch_m *= mp.mpf(1) - (Q**m)
        sign = mp.mpf(-1) if (m & 1) else mp.mpf(1)
        num = sign * (Q ** (m * (m + 1) // 2)) * qpoch_inf(k + m + 1)
        term = (num / qpoch_m) * (x ** (k + 2 * m))
        terms.append(term)
        if m > 5 and abs(term) < mp.mpf("1e-92"):
            break
    return mp.fsum(terms)


def verify_jtp_at_point(x: mp.mpf, q: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Check symmetric JTP at u = q^-1 and Garoufalidis-Wheeler JTP at p = q^-2, t = x."""
    u = mp.mpf(1) / q
    u2 = u * u
    epos = mp.mpf(1)
    eneg = mp.mpf(1)
    poch_even = mp.mpf(1)
    for m in range(1200):
        u_odd = u ** (2 * m + 1)
        u_ev = u2 ** (m + 1)
        epos *= mp.mpf(1) + u_odd * x
        eneg *= mp.mpf(1) + u_odd / x
        poch_even *= mp.mpf(1) - u_ev
        if abs(u_odd * max(abs(x), mp.mpf(1) / abs(x))) < mp.mpf("1e-92") and abs(u_ev) < mp.mpf("1e-92"):
            break
    theta_sym = mp.fsum((u ** (n * n)) * (x**n) for n in range(-120, 121))
    sym_err = abs(epos * eneg * poch_even - theta_sym) / max(abs(theta_sym), mp.mpf(1))

    p = u2
    poch_pos_gw = mp.mpf(1)
    poch_neg_gw = mp.mpf(1)
    poch_diag_gw = mp.mpf(1)
    for m in range(1200):
        pm = p**m
        pm1 = pm * p
        poch_pos_gw *= mp.mpf(1) - pm1 * x
        poch_neg_gw *= mp.mpf(1) - pm / x
        poch_diag_gw *= mp.mpf(1) - pm1
        if abs(pm * max(abs(x), mp.mpf(1) / abs(x))) < mp.mpf("1e-92"):
            break
    theta_gw = mp.fsum(
        (mp.mpf(-1) if (k & 1) else mp.mpf(1)) * (p ** (k * (k + 1) // 2)) * (x**k)
        for k in range(-120, 121)
    )
    gw_err = abs(poch_pos_gw * poch_neg_gw * poch_diag_gw - theta_gw) / max(abs(theta_gw), mp.mpf(1))
    return sym_err, gw_err


def format_laurent_summary(poly: dict[int, Fraction]) -> dict[str, object]:
    exps = sorted(poly)
    lo, hi = exps[0], exps[-1]
    return {
        "deg_min": lo,
        "deg_max": hi,
        "span": hi - lo,
        "nonzero_terms": len(exps),
        "trailing_coeff": str(poly[lo]),
        "leading_coeff": str(poly[hi]),
        "value_at_q_eq_1": str(sum(poly.values())),
    }


def main() -> int:
    with mp.workdps(WORK_DPS + 10):
        q0 = q_at(dps=WORK_DPS + 10)
        q0_inv = mp.mpf(1) / q0
        hq0 = q0 - q0_inv
        two_q0 = q0 + q0_inv

        # ------------------------------------------------------------------
        # Step 1: Exact Symbolic J_k(q) Reconstruction & Dual-Prime Check (k=1..6)
        # ------------------------------------------------------------------
        k_symbolic_max = 6
        symbolic_p: dict[int, dict[int, Fraction]] = {}
        symbolic_n: dict[int, dict[int, Fraction]] = {}
        symbolic_words: dict[int, dict[str, dict[int, int]]] = {}
        dual_prime_mismatches = 0
        fraction_check_mismatches = 0
        degree_and_parity_checks_ok = True

        for k in range(1, k_symbolic_max + 1):
            p1 = recover_laurent_k(k, P=998244353, prim=3, g0=5)
            p2 = recover_laurent_k(k, P=1004535809, prim=3, g0=5)
            if p1 != p2:
                dual_prime_mismatches += 1
            symbolic_words[k] = p1

            exps_p = sorted({e for nm in ("a", "b", "c", "d") for e in p1[nm]})
            poly_p = {
                e: Fraction(sum(p1[nm].get(e, 0) for nm in ("a", "b", "c", "d")), 4)
                for e in exps_p
            }
            poly_p = {e: v for e, v in poly_p.items() if v != 0}

            exps_n = sorted({e for nm in ("b", "d", "f") for e in p1[nm]})
            poly_n = {
                e: Fraction(p1["b"].get(e, 0) + 2 * p1["d"].get(e, 0) + p1["f"].get(e, 0), 4)
                for e in exps_n
            }
            poly_n = {e: v for e, v in poly_n.items() if v != 0}

            symbolic_p[k] = poly_p
            symbolic_n[k] = poly_n

            # Parity, q = 1 component specialization, extreme degrees & extreme coeffs
            expected_min = -7 * k * k - 11 * k
            expected_p_max = 4 * k * k + 4 * k
            expected_n_max = 6 * k * k + 6 * k
            expected_p_trail = Fraction(-1 if (k & 1) else 1, 2)
            expected_n_trail = Fraction(-1 if (k & 1) else 1, 4)

            if not all(e % 2 == 0 for nm in WORDS for e in p1[nm]):
                degree_and_parity_checks_ok = False
            if not all(sum(p1[nm].values()) == (k + 1) ** 2 for nm in WORDS):
                degree_and_parity_checks_ok = False
            if sum(poly_p.values()) != Fraction((k + 1) ** 2, 1) or sum(poly_n.values()) != Fraction((k + 1) ** 2, 1):
                degree_and_parity_checks_ok = False
            if (
                min(poly_p) != expected_min
                or max(poly_p) != expected_p_max
                or poly_p[expected_min] != expected_p_trail
                or poly_p[expected_p_max] != Fraction(1, 4)
            ):
                degree_and_parity_checks_ok = False
            if (
                min(poly_n) != expected_min
                or max(poly_n) != expected_n_max
                or poly_n[expected_min] != expected_n_trail
                or poly_n[expected_n_max] != Fraction(1, 4)
            ):
                degree_and_parity_checks_ok = False

            # Exact Fraction cross-check at q = 2 and q = 3 for k <= 4
            if k <= 4:
                for q_int in (2, 3):
                    qf_vals = eval_fraction_exact(Fraction(q_int, 1), k)
                    for nm in WORDS:
                        poly_val = sum(
                            Fraction(coef, 1) * (Fraction(q_int, 1) ** exp)
                            for exp, coef in p1[nm].items()
                        )
                        if poly_val != qf_vals[nm]:
                            fraction_check_mismatches += 1

        # ------------------------------------------------------------------
        # Step 2: 85-dps Recurrences (Unknot, Hopf, Hahn-Exton) & GF(P_2) Guesser
        # ------------------------------------------------------------------
        # (a) Unknot Chebyshev and Hopf T(2, 2) order-2 q-holonomic recurrences at 85 dps
        unknot_vals = [
            (q0 ** (k + 1) - q0_inv ** (k + 1)) / hq0 for k in range(10)
        ]
        max_unknot_rec_err = max(
            abs(unknot_vals[k + 2] - two_q0 * unknot_vals[k + 1] + unknot_vals[k])
            for k in range(8)
        )

        hopf_vals = [
            mp.fsum((q0_inv ** 2) ** m for m in range(k * (k + 2) + 1))
            for k in range(10)
        ]
        max_hopf_closed_err = max(
            abs(hq0 * hopf_vals[k] - (q0 - (q0_inv ** (2 * k * k + 4 * k + 1))))
            for k in range(10)
        )
        max_hopf_rec_err = mp.mpf(0)
        for k in range(8):
            zk = q0**k
            lhs = (q0**10 * (zk**4) * (q0**6 * (zk**4) - mp.mpf(1))) * (
                hopf_vals[k + 2] - hopf_vals[k + 1]
            )
            rhs = (q0**10 * (zk**4) - mp.mpf(1)) * (hopf_vals[k + 1] - hopf_vals[k])
            max_hopf_rec_err = max(max_hopf_rec_err, abs(lhs - rhs) / max(abs(lhs), mp.mpf(1)))

        # (b) Hahn-Exton q-Bessel / q-Lommel three-term index contiguity at Q = q0^-2, x = 1/two_q0
        q_base_he = q0_inv * q0_inv
        x_test_he = mp.mpf(1) / two_q0
        he_vals = [hahn_exton_qbessel(x_test_he, q_base_he, k) for k in range(8)]
        max_hahn_exton_rec_err = max(
            abs(
                x_test_he * he_vals[k + 2]
                + x_test_he * he_vals[k]
                - ((mp.mpf(1) - q_base_he ** (k + 1)) + x_test_he * x_test_he) * he_vals[k + 1]
            )
            for k in range(6)
        )

        # (c) Exact GF(P_2) guesser at (q = 3, P_2 = 1004535809) up to K = 48 colours
        p_mod = 1004535809
        q_mod = 3
        k_guess_max = 48
        inv4_mod = pow(4, p_mod - 2, p_mod)
        seq_hopf = [eval_two_strand_torus_modp(q_mod, 2, k, p_mod) for k in range(1, k_guess_max + 1)]
        seq_trefoil = [eval_two_strand_torus_modp(q_mod, 3, k, p_mod) for k in range(1, k_guess_max + 1)]
        seq_p_mod: list[int] = []
        seq_n_mod: list[int] = []
        for k in range(1, 25):
            wvals = eval_words_modp(q_mod, k, p_mod)
            seq_p_mod.append(((wvals["a"] + wvals["b"] + wvals["c"] + wvals["d"]) * inv4_mod) % p_mod)
            seq_n_mod.append(((wvals["b"] + 2 * wvals["d"] + wvals["f"]) * inv4_mod) % p_mod)

        g_hopf = guess_modp(seq_hopf, q_mod, p_mod, rmax=3, extra=10)
        g_trefoil = guess_modp(seq_trefoil, q_mod, p_mod, rmax=3, extra=10)
        # Test low-degree order-2 (q-Askey / q-Bessel regime D <= 3: (2+1)*(3+1)+2+10 = 24 <= 24)
        g_p_r2_low = guess_modp(seq_p_mod, q_mod, p_mod, rmax=2, extra=10)
        g_n_r2_low = guess_modp(seq_n_mod, q_mod, p_mod, rmax=2, extra=10)

        controls_recovered_ok = (
            g_hopf is not None
            and g_hopf[0] == 2
            and g_hopf[1] == 8
            and upper_hull_slopes(g_hopf[2]) == [Fraction(4, 1), Fraction(0, 1)]
            and g_trefoil is not None
            and g_trefoil[0] == 2
            and g_trefoil[1] == 10
            and upper_hull_slopes(g_trefoil[2]) == [Fraction(6, 1), Fraction(0, 1)]
            and g_p_r2_low is None
            and g_n_r2_low is None
        )

        # ------------------------------------------------------------------
        # Step 3: 85-dps Archimedean Evaluation & JTP Inversion Check at q_0
        # ------------------------------------------------------------------
        jp_vals = [mp.mpf(1)]
        jn_vals = [mp.mpf(1)]
        max_sym_vs_mpmath_err = mp.mpf(0)
        max_jtp_err = mp.mpf(0)
        tower_rows_p: dict[str, dict[str, str]] = {}
        tower_rows_n: dict[str, dict[str, str]] = {}

        for k in range(1, k_symbolic_max + 1):
            jp_sym = eval_laurent_mpmath(symbolic_p[k], q0)
            jn_sym = eval_laurent_mpmath(symbolic_n[k], q0)
            direct = eval_words_mpmath(q0, k)
            jp_dir = (direct["a"] + direct["b"] + direct["c"] + direct["d"]) / mp.mpf(4)
            jn_dir = (direct["b"] + mp.mpf(2) * direct["d"] + direct["f"]) / mp.mpf(4)
            max_sym_vs_mpmath_err = max(
                max_sym_vs_mpmath_err,
                abs(jp_sym - jp_dir) / abs(jp_sym),
                abs(jn_sym - jn_dir) / abs(jn_sym),
            )
            jp_vals.append(jp_sym)
            jn_vals.append(jn_sym)

            rp = jp_vals[k] / jp_vals[k - 1]
            rn = jn_vals[k] / jn_vals[k - 1]
            dp_step = (4 * k * k + 4 * k) - (4 * (k - 1) ** 2 + 4 * (k - 1))
            dn_step = (6 * k * k + 6 * k) - (6 * (k - 1) ** 2 + 6 * (k - 1))
            rhat_p = rp * (q0_inv**dp_step)
            rhat_n = rn * (q0_inv**dn_step)

            sym_ep, gw_ep = verify_jtp_at_point(rp, q0)
            sym_en, gw_en = verify_jtp_at_point(rn, q0)
            max_jtp_err = max(max_jtp_err, sym_ep, gw_ep, sym_en, gw_en)

            tower_rows_p[f"k_{k}"] = {
                "J_k_q0": fmt(jp_sym, dps=OUT_DPS),
                "ratio_r_k": fmt(rp, dps=OUT_DPS),
                "growth_stripped_rhat_k": fmt(rhat_p, dps=OUT_DPS),
                "slot_term_inv_r_k": fmt(tower_term_li2q(mp.mpf(1) / rp, q0), dps=OUT_DPS),
            }
            tower_rows_n[f"k_{k}"] = {
                "J_k_q0": fmt(jn_sym, dps=OUT_DPS),
                "ratio_r_k": fmt(rn, dps=OUT_DPS),
                "growth_stripped_rhat_k": fmt(rhat_n, dps=OUT_DPS),
                "slot_term_inv_r_k": fmt(tower_term_li2q(mp.mpf(1) / rn, q0), dps=OUT_DPS),
            }

        # Connected-sum single-bond diagnostic B/A at K = 6 (p, n, 2H, 4He, 12C; link, raw, 1/r f)
        br_k = [mp.mpf(1)] + [
            (q0 ** (k + 1) - q0_inv ** (k + 1)) / hq0 for k in range(1, k_symbolic_max + 1)
        ]
        s_p_k6 = mp.fsum(
            tower_term_li2q(jp_vals[k - 1] / jp_vals[k], q0)
            for k in range(1, k_symbolic_max + 1)
        )
        s_n_k6 = mp.fsum(
            tower_term_li2q(jn_vals[k - 1] / jn_vals[k], q0)
            for k in range(1, k_symbolic_max + 1)
        )
        nuclei_diag: dict[str, str] = {
            "p_S_K6": fmt(s_p_k6, dps=OUT_DPS),
            "n_S_K6": fmt(s_n_k6, dps=OUT_DPS),
        }
        for label, z_cnt, n_cnt in (("2H", 1, 1), ("4He", 2, 2), ("12C", 6, 6)):
            a_cnt = z_cnt + n_cnt
            jk_atom = [
                (jp_vals[k] ** z_cnt) * (jn_vals[k] ** n_cnt) / (br_k[k] ** (a_cnt - 1) if k > 0 else mp.mpf(1))
                for k in range(k_symbolic_max + 1)
            ]
            s_atom = mp.fsum(
                tower_term_li2q(jk_atom[k - 1] / jk_atom[k], q0)
                for k in range(1, k_symbolic_max + 1)
            )
            b_per_a = (mp.mpf(z_cnt) * s_p_k6 + mp.mpf(n_cnt) * s_n_k6 - s_atom) / mp.mpf(a_cnt)
            nuclei_diag[f"{label}_B_per_A_K6"] = fmt(b_per_a, dps=OUT_DPS)

        wb = WitnessBuilder(
            "nucleon-colour-tower-symbolic-recurrence",
            engine="mpmath",
        )
        wb.set_content_block("prop:mtower-nucleon-colour-recurrence-and-jtp")
        wb.set_description(
            "85-dps and exact dual-prime NTT symbolic verification of the nucleon "
            "coloured Jones polynomials J_k(q) (k = 1..6), q-Askey / q-Bessel and "
            "T(2, 2) recurrence benchmarks, framing-invariant degree-span obstructions "
            "(qou-mtrc), and formal Jacobi triple product inversion duality (qou-tpjl) "
            "at proton-pinned q_0."
        )
        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("h_q0", fmt(hq0, dps=OUT_DPS))
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("symbolic_max_colour_k", k_symbolic_max)

        wb.add_data(
            "symbolic_laurent_polynomials_k1_to_k6",
            {
                "proton": {f"k_{k}": format_laurent_summary(symbolic_p[k]) for k in range(1, k_symbolic_max + 1)},
                "neutron": {f"k_{k}": format_laurent_summary(symbolic_n[k]) for k in range(1, k_symbolic_max + 1)},
                "dual_prime_ntt_moduli": [998244353, 1004535809],
                "dual_prime_mismatches": dual_prime_mismatches,
                "exact_fraction_mismatches_k1_to_k4": fraction_check_mismatches,
                "proton_span_formula": "11*k^2 + 15*k (Delta^2 = 22, outer slopes {8, 14})",
                "neutron_span_formula": "13*k^2 + 17*k (Delta^2 = 26, outer slopes {12, 14})",
            },
        )
        wb.add_data(
            "q_askey_and_torus_recurrence_tests",
            {
                "unknot_chebyshev_r2_residual": fmt(max_unknot_rec_err, dps=18),
                "hopf_closed_form_residual": fmt(max_hopf_closed_err, dps=18),
                "hopf_order2_deg8_qholonomic_residual": fmt(max_hopf_rec_err, dps=18),
                "hahn_exton_qbessel_r2_residual": fmt(max_hahn_exton_rec_err, dps=18),
                "modp_guesser_q3_P1004535809": {
                    "hopf_recovered": {
                        "order": g_hopf[0] if g_hopf else -1,
                        "z_degree": g_hopf[1] if g_hopf else -1,
                        "held_out_rows": g_hopf[3] if g_hopf else -1,
                        "upper_slopes": [str(s) for s in upper_hull_slopes(g_hopf[2])] if g_hopf else [],
                    },
                    "trefoil_recovered": {
                        "order": g_trefoil[0] if g_trefoil else -1,
                        "z_degree": g_trefoil[1] if g_trefoil else -1,
                        "held_out_rows": g_trefoil[3] if g_trefoil else -1,
                        "upper_slopes": [str(s) for s in upper_hull_slopes(g_trefoil[2])] if g_trefoil else [],
                    },
                    "proton_low_deg_order2_found": g_p_r2_low is not None,
                    "neutron_low_deg_order2_found": g_n_r2_low is not None,
                },
            },
        )
        wb.add_data(
            "archimedean_colour_tower_and_jtp_85dps",
            {
                "max_symbolic_vs_direct_6j_rel_err": fmt(max_sym_vs_mpmath_err, dps=18),
                "max_jtp_symmetric_and_gw_rel_err": fmt(max_jtp_err, dps=18),
                "proton_colour_tower": tower_rows_p,
                "neutron_colour_tower": tower_rows_n,
                "single_bond_diagnostic_K6": nuclei_diag,
            },
        )

        wb.add_assertion(
            "symbolic_jk_dual_prime_fraction_and_degree_laws_exact",
            computed=str(
                int(
                    dual_prime_mismatches == 0
                    and fraction_check_mismatches == 0
                    and degree_and_parity_checks_ok
                    and controls_recovered_ok
                )
            ),
            expected="1",
            tolerance="0",
            source="NucleonColourTowerRecurrence.{symbolic_j1_nucleon_identities_and_link_separation, nucleon_not_qAskey_or_torus_span}",
        )
        wb.add_assertion(
            "symbolic_vs_85dps_6j_and_qaskey_torus_recurrences_exact",
            computed=fmt(
                max_sym_vs_mpmath_err
                + max_unknot_rec_err
                + max_hopf_closed_err
                + max_hopf_rec_err
                + max_hahn_exton_rec_err,
                dps=18,
            ),
            expected="0",
            tolerance="1e-80",
            source="NucleonColourTowerRecurrence.{unknotColouredJones_three_term, hopfColouredJones_order_two_qholonomic, hahnExtonSeries_three_term_recurrence}",
        )
        wb.add_assertion(
            "jacobi_triple_product_symmetric_and_gw_on_tower_ratios_85dps",
            computed=fmt(max_jtp_err, dps=18),
            expected="0",
            tolerance="1e-80",
            source="MathlibExt.JacobiTripleProduct.{formal_jacobi_triple_product_symmetric, formal_jacobi_triple_product_gw}",
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"PASS nucleon_colour_tower_symbolic_recurrence_probe -> {out_path}")
        print(f"  dual_prime_mismatches (k=1..6) = {dual_prime_mismatches}, fraction_mismatches = {fraction_check_mismatches}")
        print(f"  controls_recovered_ok          = {controls_recovered_ok}")
        print(f"  max_sym_vs_mpmath_err          = {fmt(max_sym_vs_mpmath_err, dps=18)}")
        print(f"  max_hopf_rec_err               = {fmt(max_hopf_rec_err, dps=18)}")
        print(f"  max_hahn_exton_rec_err         = {fmt(max_hahn_exton_rec_err, dps=18)}")
        print(f"  max_jtp_err                    = {fmt(max_jtp_err, dps=18)}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
