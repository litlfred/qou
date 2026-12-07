#!/usr/bin/env python3
"""diagonal_insertion_trace_engine.py — Cycle-factorized tensor-picture
diagonal-insertion expansion and high-precision convergence engine (bean qou-qqm4).

Eliminates the exponential O(2^{3A}) Hilbert-space scan in the tensor-picture
diagonal-insertion expansion

    R_check = s + diag(q - 1, 0, h, q - 1),    tr_M(W) = (1 + q^2)^{-n} Tr(K^{ox n} W),

by factoring non-deleted swap products into disjoint cycles of sigma_S in S_n.
A spin configuration b in {0, 1}^n survives a subset S of m = |S| deleted letters
if and only if b is constant on every cycle of sigma_S. Only the <= 2m cycles T
passing through the m deleted crossings couple to the insertion scalars; every
untouched cycle C_r (r not in T) factors out analytically as (1 + q^{2|C_r|}).
Moreover, each diagonal insertion carries valuation >= 1 in eps = q - 1, reducing
the inner polynomial degree to K - m (pure integer arithmetic at the top class
m = K). The resulting cost is O(4^K * binom(L, <= K)), independent of 2^{3A}.

Zero binary64 intermediates: all symbolic series use exact `fractions.Fraction` /
Python `int`; all Archimedean evaluations at q_0 run under `mpmath.workdps >= 95`
via `q_parameter.q_at` and emit 80-digit strings.

@module computations/diagonal_insertion_trace_engine
"""
from __future__ import annotations

import sys
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path

_HERE = Path(__file__).resolve().parent
for _p in (
    str(_HERE),
    str(_HERE / "substrate"),
    str(_HERE / "hecke"),
    str(_HERE / "markov"),
    str(_HERE / "habiro"),
    str(_HERE.parent / "tools" / "pyhecke" / "python"),
    str(_HERE.parent / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from canonical_braid_crossings import atom_canonical_crossings  # noqa: E402


def binom_int(n: int, k: int) -> int:
    """Exact integer binomial coefficient C(n, k) without importing `math`."""
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    acc = 1
    for i in range(k):
        acc = (acc * (n - i)) // (i + 1)
    return acc


def pmul(a: list[F], b: list[F], deg: int) -> list[F]:
    """Truncated series product up to degree `deg` over exact `Fraction`."""
    out = [F(0)] * (deg + 1)
    la = min(len(a), deg + 1)
    lb = min(len(b), deg + 1)
    for i in range(la):
        ai = a[i]
        if ai == 0:
            continue
        for j in range(min(lb, deg + 1 - i)):
            out[i + j] += ai * b[j]
    return out


def padd(a: list[F], b: list[F]) -> list[F]:
    """Componentwise sum of equal-length `Fraction` series."""
    return [x + y for x, y in zip(a, b)]


def psub(a: list[F], b: list[F]) -> list[F]:
    """Componentwise difference of equal-length `Fraction` series."""
    return [x - y for x, y in zip(a, b)]


def pdiv(a: list[F], b: list[F], deg: int) -> list[F]:
    """Truncated series quotient `a / b` up to degree `deg` (`b[0] != 0`)."""
    if b[0] == 0:
        raise ValueError("series division requires nonzero constant term")
    out = [F(0)] * (deg + 1)
    b0 = b[0]
    for k in range(deg + 1):
        ak = a[k] if k < len(a) else F(0)
        s = ak - sum(out[i] * b[k - i] for i in range(k) if (k - i) < len(b))
        out[k] = s / b0
    return out


def series_q_inv(K: int) -> list[F]:
    """Exact series of q^{-1} = (1 + eps)^{-1} = sum_{k=0}^K (-1)^k eps^k."""
    return [F((-1) ** k) for k in range(K + 1)]


def series_h(K: int) -> list[F]:
    """Exact series of h = q - q^{-1} = (1 + eps) - (1 + eps)^{-1} to order K."""
    inv = series_q_inv(K)
    q = [F(1)] + ([F(1)] if K >= 1 else []) + [F(0)] * max(0, K - 1)
    return psub(q[: K + 1], inv)


def series_delta(K: int) -> list[F]:
    """Exact series of delta(q) = (q - 1)^2 (1 - q^{-4}) / 3 in eps = q - 1.

    Since 1 - q^{-4} = O(eps), delta(1 + eps) = (4/3) eps^3 - (10/3) eps^4 + ...
    """
    inv = series_q_inv(K)
    inv2 = pmul(inv, inv, K)
    inv4 = pmul(inv2, inv2, K)
    one_minus_inv4 = [F(1) - inv4[0]] + [-x for x in inv4[1:]]
    eps2 = ([F(0), F(0), F(1)] + [F(0)] * max(0, K - 2))[: K + 1]
    return [x / F(3) for x in pmul(eps2, one_minus_inv4, K)]


def letter_d_series(kind: str, K: int) -> list[F]:
    """Exact eps-series of the Hecke shift `d` for a canonical crossing kind."""
    if kind == "sigma":
        return [F(0)] * (K + 1)
    h = series_h(K)
    if kind == "sigma_inv":
        return [-x for x in h]
    if kind == "averaged":
        return [-x / F(2) for x in h]
    if kind == "averaged_weighted":
        dlt = series_delta(K)
        fac = [F(1, 2)] + [F(0)] * K
        fac = psub(fac, [x / F(4) for x in dlt])
        return [-x for x in pmul(h, fac, K)]
    raise ValueError(f"unknown crossing kind {kind!r}")


def normaliser_inv_series(n: int, K: int) -> list[F]:
    """Exact eps-series of (1 + q^2)^{-n} = 2^{-n} (1 + eps + eps^2/2)^{-n}."""
    u = ([F(0), F(1), F(1, 2)] + [F(0)] * max(0, K - 2))[: K + 1]
    inv = [F(1)] + [F(0)] * K
    upow = [F(1)] + [F(0)] * K
    coef = F(1)
    for j in range(1, K + 1):
        upow = pmul(upow, u, K)
        coef = coef * F(-n - j + 1) / F(j)
        inv = padd(inv, [coef * x for x in upow])
    two_n = F(1 << n)
    return [x / two_n for x in inv]


def cycle_factorized_word_expansion(
    n: int,
    crossings: list[tuple[int, str]],
    K: int,
) -> tuple[list[F], dict[int, list[F]]]:
    """Exact order-K eps-series of tr_M(W) via cycle-factorized diagonal insertions.

    Matches `c2_diagonal_insertion_expansion_probe.trace_expansion` bit-for-bit:
    letters act right-to-left (`idx = L - 1, ..., 0`), `K = diag(1, q^2)` per
    tensor factor, and the trace is normalised by `(1 + q^2)^{-n}`.

    Returns `(total_series, by_class_series)` where `by_class_series[m]` is the
    normalised contribution of deletion subsets `S` of cardinality `|S| = m`.
    """
    if K < 0:
        raise ValueError(f"K must be non-negative, got {K}")
    L = len(crossings)
    steps = [(int(crossings[L - 1 - t][0]), crossings[L - 1 - t][1]) for t in range(L)]
    gens = [g for g, _ in steps]
    kinds = [k for _, k in steps]

    # Precompute contiguous swap-block permutations B[a][b] for 0 <= a <= b <= L.
    # If site x right before step a holds initial bit pi[x], then right before
    # step b (with no deletions in [a, b)) site x holds initial bit pi[B[a][b][x]].
    B: list[list[tuple[int, ...]]] = [[() for _ in range(L + 1)] for _ in range(L + 1)]
    for a in range(L + 1):
        p = list(range(n))
        B[a][a] = tuple(p)
        for b in range(a, L):
            g = gens[b]
            p[g], p[g + 1] = p[g + 1], p[g]
            B[a][b + 1] = tuple(p)

    # Precompute (pattern_scalar / eps) to degree K - 1, plus its integer leading term.
    eps1 = [F(0), F(1)] + [F(0)] * K
    h1 = series_h(K + 1)
    pat_div_eps: dict[tuple[str, int, int], list[F]] = {}
    pat_lead_int: dict[tuple[str, int, int], int] = {}
    for kind in ("sigma", "sigma_inv", "averaged", "averaged_weighted"):
        d_ser = letter_d_series(kind, K + 1)
        for bg in (0, 1):
            for bg1 in (0, 1):
                if bg == bg1:
                    s = padd(eps1, d_ser)
                elif bg == 0:
                    s = d_ser
                else:
                    s = padd(h1, d_ser)
                if s[0] != 0 or s[1].denominator != 1:
                    raise AssertionError(f"unexpected valuation for {kind} ({bg},{bg1}): {s[:2]}")
                pat_div_eps[(kind, bg, bg1)] = s[1 : K + 1]
                pat_lead_int[(kind, bg, bg1)] = int(s[1])

    # Precompute q^{2*m} and (1 + q^{2*m}) up to degree K for cycle lengths m <= n.
    q2 = ([F(1), F(2), F(1)] + [F(0)] * max(0, K - 2))[: K + 1]
    q2_pow: dict[int, list[F]] = {0: [F(1)] + [F(0)] * K}
    untouched_fac: dict[int, list[F]] = {}
    for clen in range(1, n + 1):
        q2_pow[clen] = pmul(q2_pow[clen - 1], q2, K)
        uf = list(q2_pow[clen])
        uf[0] += F(1)
        untouched_fac[clen] = uf

    norm = normaliser_inv_series(n, K)
    by_class: dict[int, list[F]] = {}
    total = [F(0)] * (K + 1)

    for size in range(K + 1):
        if size > L:
            by_class[size] = [F(0)] * (K + 1)
            continue
        drem = K - size
        acc_int = 0
        acc = [F(0)] * (drem + 1)
        vis = [-1] * n
        cyc_of = [0] * n
        stamp = 0

        for S in combinations(range(L), size):
            stamp += 1
            if size == 0:
                pi_end: tuple[int, ...] | list[int] = B[0][L]
                pairs: list[tuple[int, int, str]] = []
            else:
                pi_cur: tuple[int, ...] | list[int] = B[0][S[0]]
                g0 = gens[S[0]]
                pairs = [(pi_cur[g0], pi_cur[g0 + 1], kinds[S[0]])]
                for idx_s in range(1, size):
                    blk = B[S[idx_s - 1] + 1][S[idx_s]]
                    pi_cur = [pi_cur[y] for y in blk]
                    gm = gens[S[idx_s]]
                    pairs.append((pi_cur[gm], pi_cur[gm + 1], kinds[S[idx_s]]))
                blk_end = B[S[-1] + 1][L]
                pi_end = [pi_cur[y] for y in blk_end]

            cyc_len: list[int] = []
            cid = 0
            for i in range(n):
                if vis[i] != stamp:
                    clen = 0
                    cur = i
                    while vis[cur] != stamp:
                        vis[cur] = stamp
                        cyc_of[cur] = cid
                        clen += 1
                        cur = pi_end[cur]
                    cyc_len.append(clen)
                    cid += 1

            if size == 0:
                prod_u = [F(1)] + [F(0)] * drem
                for cl in cyc_len:
                    prod_u = pmul(prod_u, untouched_fac[cl][: drem + 1], drem)
                acc = padd(acc, prod_u)
                continue

            touched_map: dict[int, int] = {}
            touched_lens: list[int] = []
            step_cyc: list[tuple[int, int, str]] = []
            for u, v, kind in pairs:
                cu, cv = cyc_of[u], cyc_of[v]
                if cu not in touched_map:
                    touched_map[cu] = len(touched_lens)
                    touched_lens.append(cyc_len[cu])
                if cv not in touched_map:
                    touched_map[cv] = len(touched_lens)
                    touched_lens.append(cyc_len[cv])
                step_cyc.append((touched_map[cu], touched_map[cv], kind))

            nt = len(touched_lens)
            if drem == 0:
                untouched_count = cid - nt
                t_sum = 0
                for mask in range(1 << nt):
                    prod_val = 1
                    for r_u, r_v, kind in step_cyc:
                        val = pat_lead_int[(kind, (mask >> r_u) & 1, (mask >> r_v) & 1)]
                        if val == 0:
                            prod_val = 0
                            break
                        prod_val *= val
                    t_sum += prod_val
                if t_sum:
                    acc_int += t_sum << untouched_count
            else:
                prod_u = [F(1)] + [F(0)] * drem
                for c_idx, cl in enumerate(cyc_len):
                    if c_idx not in touched_map:
                        prod_u = pmul(prod_u, untouched_fac[cl][: drem + 1], drem)
                t_poly = [F(0)] * (drem + 1)
                for mask in range(1 << nt):
                    tot_down = 0
                    for t_idx in range(nt):
                        if (mask >> t_idx) & 1:
                            tot_down += touched_lens[t_idx]
                    term = q2_pow[tot_down][: drem + 1]
                    zero = False
                    for r_u, r_v, kind in step_cyc:
                        p_ser = pat_div_eps[(kind, (mask >> r_u) & 1, (mask >> r_v) & 1)][
                            : drem + 1
                        ]
                        if all(x == 0 for x in p_ser):
                            zero = True
                            break
                        term = pmul(term, p_ser, drem)
                    if not zero:
                        t_poly = padd(t_poly, term)
                acc = padd(acc, pmul(prod_u, t_poly, drem))

        if drem == 0:
            acc = [F(acc_int)]
        shifted = ([F(0)] * size + acc)[: K + 1]
        cls_norm = pmul(shifted, norm, K)
        by_class[size] = cls_norm
        total = padd(total, cls_norm)

    return total, by_class


def cycle_factorized_trace_expansion(
    Z: int,
    N: int,
    include_inter: bool,
    K: int,
    *,
    intra_order: str = "borromean",
    ordering: list[str] | None = None,
    m_pp: int = 1,
    m_pn: int = 1,
    m_nn: int = 1,
) -> tuple[list[F], dict[int, list[F]]]:
    """Exact order-K eps-series of tr_M for canonical atomic braid (Z, N)."""
    n = 3 * (Z + N)
    crossings = atom_canonical_crossings(
        Z,
        N,
        include_inter=include_inter,
        m_pp=m_pp,
        m_pn=m_pn,
        m_nn=m_nn,
        intra_order=intra_order,
        ordering=ordering,
    )
    return cycle_factorized_word_expansion(n, crossings, K)


def eps_to_hbar_coeffs(a_ser: list[F]) -> list[F]:
    """Convert eps = q - 1 Taylor coefficients `a_k` to hbar_q = 1 - q^{-1}
    coefficients `c_k^{(hbar)}`:

        eps = hbar_q / (1 - hbar_q)  =>  c_0 = a_0,
        c_k^{(hbar)} = sum_{j=1}^k binom(k - 1, j - 1) * a_j   (k >= 1).
    """
    if not a_ser:
        return []
    out = [a_ser[0]]
    for k in range(1, len(a_ser)):
        out.append(sum((F(binom_int(k - 1, j - 1)) * a_ser[j] for j in range(1, k + 1)), F(0)))
    return out


def eps_to_quotient_shift_coeffs(a_ser: list[F]) -> list[F]:
    """Compute `b_k = [eps^{k-1}]((Delta_tr - a_0) / hbar_q) = a_{k-1} + a_k` for k >= 2,
    with `b_0 = a_0` and `b_1 = a_1`.

    Note `b_1 = c_1^{(hbar)} = a_1` and `b_2 = c_2^{(hbar)} = a_1 + a_2`, whereas at
    k = 3 they split: `b_3 = a_2 + a_3` vs `c_3^{(hbar)} = a_1 + 2*a_2 + a_3 = c_2 + b_3`.
    """
    if not a_ser:
        return []
    out = [a_ser[0]]
    if len(a_ser) >= 2:
        out.append(a_ser[1])
    for k in range(2, len(a_ser)):
        out.append(a_ser[k - 1] + a_ser[k])
    return out


def delta_trace_jet_summary(
    Z: int,
    N: int,
    K: int,
    *,
    intra_order: str = "borromean",
    ordering: list[str] | None = None,
) -> dict[str, object]:
    """Compute free, atom, and Delta_tr = tr_M(free) - tr_M(atom) to order K in eps,
    with insertion-class decomposition `|S| = 0..K` and all three jet coordinates."""
    free_ser, free_cls = cycle_factorized_trace_expansion(
        Z, N, False, K, intra_order=intra_order, ordering=ordering
    )
    atom_ser, atom_cls = cycle_factorized_trace_expansion(
        Z, N, True, K, intra_order=intra_order, ordering=ordering
    )
    a_ser = psub(free_ser, atom_ser)
    b_ser = eps_to_quotient_shift_coeffs(a_ser)
    c_hbar = eps_to_hbar_coeffs(a_ser)
    cls_delta = {m: psub(free_cls[m], atom_cls[m]) for m in range(K + 1)}
    return {
        "Z": Z,
        "N": N,
        "A": Z + N,
        "n_strands": 3 * (Z + N),
        "intra_order": intra_order,
        "free_eps": free_ser,
        "atom_eps": atom_ser,
        "a_eps": a_ser,
        "b_quotient": b_ser,
        "c_hbar": c_hbar,
        "class_delta_eps": cls_delta,
        "class_free_eps": free_cls,
        "class_atom_eps": atom_cls,
    }


def one_nucleon_exact_series(is_proton: bool, K: int, *, intra_order: str = "borromean") -> list[F]:
    """Exact order-K eps-series of a single 3-strand nucleon word (8 basis states)."""
    Z, N = (1, 0) if is_proton else (0, 1)
    crossings = atom_canonical_crossings(Z, N, include_inter=False, intra_order=intra_order)
    order = list(range(len(crossings) - 1, -1, -1))
    q_s = ([F(1), F(1)] + [F(0)] * max(0, K - 1))[: K + 1]
    h_s = series_h(K)
    d_s = {k: letter_d_series(k, K) for k in ("sigma", "sigma_inv", "averaged", "averaged_weighted")}
    q2 = ([F(1), F(2), F(1)] + [F(0)] * max(0, K - 2))[: K + 1]
    q2p = {0: [F(1)] + [F(0)] * K}
    for m in range(1, 4):
        q2p[m] = pmul(q2p[m - 1], q2, K)

    tot = [F(0)] * (K + 1)
    for b in range(8):
        vec: dict[int, list[F]] = {b: [F(1)] + [F(0)] * K}
        for idx in order:
            g, kind = crossings[idx]
            dv = d_s[kind]
            qp_dv = padd(q_s, dv)
            hp_dv = padd(h_s, dv)
            mg, mg1 = 1 << g, 1 << (g + 1)
            nxt: dict[int, list[F]] = {}
            for st, c in vec.items():
                bg, bg1 = (st >> g) & 1, (st >> (g + 1)) & 1
                if bg == bg1:
                    nxt[st] = padd(nxt.get(st, [F(0)] * (K + 1)), pmul(c, qp_dv, K))
                else:
                    sw = st ^ (mg | mg1)
                    nxt[sw] = padd(nxt.get(sw, [F(0)] * (K + 1)), c)
                    diag = hp_dv if (bg == 1 and bg1 == 0) else dv
                    if any(x != 0 for x in diag):
                        nxt[st] = padd(nxt.get(st, [F(0)] * (K + 1)), pmul(c, diag, K))
            vec = nxt
        if b in vec:
            tot = padd(tot, pmul(vec[b], q2p[bin(b).count("1")], K))

    one_p_q2 = ([F(2), F(2), F(1)] + [F(0)] * max(0, K - 2))[: K + 1]
    den = [F(1)] + [F(0)] * K
    for _ in range(3):
        den = pmul(den, one_p_q2, K)
    return pdiv(tot, den, K)


def canonical_bond_series(K: int) -> dict[str, list[F]]:
    """Exact order-K eps-series of the three Markov bond factors z_D + d_bond."""
    q_s = ([F(1), F(1)] + [F(0)] * max(0, K - 1))[: K + 1]
    q2_s = pmul(q_s, q_s, K)
    q3_s = pmul(q2_s, q_s, K)
    z_d = pdiv(q3_s, [q2_s[0] + F(1)] + q2_s[1:], K)
    h_s = series_h(K)
    dw = letter_d_series("averaged_weighted", K)
    return {
        "pp": z_d,
        "nn": psub(z_d, h_s),
        "pn": padd(z_d, dw),
    }


def block_bond_product_series(
    Z: int,
    N: int,
    K: int,
    *,
    ordering: list[str] | None = None,
    intra_order: str = "borromean",
) -> tuple[list[F], list[F]]:
    """Exact order-K eps-series (free, atom) from the single-nucleon words and
    canonical Markov bond factors."""
    sp = one_nucleon_exact_series(True, K, intra_order=intra_order)
    sn = one_nucleon_exact_series(False, K, intra_order=intra_order)
    bonds = canonical_bond_series(K)
    seq = list(ordering) if ordering is not None else (["p"] * Z + ["n"] * N)
    free_s = [F(1)] + [F(0)] * K
    for x in seq:
        free_s = pmul(free_s, sp if x == "p" else sn, K)
    atom_s = list(free_s)
    for x, y in zip(seq, seq[1:]):
        bkey = "pp" if x == y == "p" else ("nn" if x == y == "n" else "pn")
        atom_s = pmul(atom_s, bonds[bkey], K)
    return free_s, atom_s


def exact_word_eval_mp(Z: int, N: int, include_inter: bool, q_mp, *, dps: int = 95):
    """Direct 2^{3A}-state tensor trace evaluation at `mpmath` `q_mp` (for A <= 3 cross-checks)."""
    with mp.workdps(dps):
        n = 3 * (Z + N)
        crossings = atom_canonical_crossings(Z, N, include_inter=include_inter)
        h_mp = q_mp - mp.mpf(1) / q_mp
        dlt_mp = ((q_mp - mp.mpf(1)) ** 2) * (mp.mpf(1) - q_mp ** (-4)) / mp.mpf(3)
        order = list(range(len(crossings) - 1, -1, -1))
        d_map = {
            "sigma": mp.mpf(0),
            "sigma_inv": -h_mp,
            "averaged": -h_mp / mp.mpf(2),
            "averaged_weighted": -h_mp * (mp.mpf(1) / mp.mpf(2) - dlt_mp / mp.mpf(4)),
        }
        tot = mp.mpf(0)
        for b in range(1 << n):
            vec = {b: mp.mpf(1)}
            for idx in order:
                g, kind = crossings[idx]
                dv = d_map[kind]
                mg, mg1 = 1 << g, 1 << (g + 1)
                nxt = {}
                for st, c in vec.items():
                    bg, bg1 = (st >> g) & 1, (st >> (g + 1)) & 1
                    if bg == bg1:
                        nxt[st] = nxt.get(st, mp.mpf(0)) + c * (q_mp + dv)
                    else:
                        sw = st ^ (mg | mg1)
                        nxt[sw] = nxt.get(sw, mp.mpf(0)) + c
                        diag = (h_mp + dv) if (bg == 1 and bg1 == 0) else dv
                        if diag != 0:
                            nxt[st] = nxt.get(st, mp.mpf(0)) + c * diag
                vec = nxt
            if b in vec:
                tot += vec[b] * (q_mp ** (2 * bin(b).count("1")))
        return tot / ((mp.mpf(1) + q_mp ** 2) ** n)


def exact_product_eval_mp(Z: int, N: int, q_mp, *, ordering: list[str] | None = None, dps: int = 95):
    """Exact `mpmath` evaluation of (tr_free, tr_atom, Delta_tr) via single-nucleon
    tensor traces and canonical Markov bond factors."""
    with mp.workdps(dps):
        tr_p = exact_word_eval_mp(1, 0, False, q_mp, dps=dps)
        tr_n = exact_word_eval_mp(0, 1, False, q_mp, dps=dps)
        h_mp = q_mp - mp.mpf(1) / q_mp
        dlt_mp = ((q_mp - mp.mpf(1)) ** 2) * (mp.mpf(1) - q_mp ** (-4)) / mp.mpf(3)
        z_d = (q_mp ** 3) / (q_mp ** 2 + mp.mpf(1))
        b_map = {
            "pp": z_d,
            "nn": z_d - h_mp,
            "pn": z_d - h_mp * (mp.mpf(1) / mp.mpf(2) - dlt_mp / mp.mpf(4)),
        }
        seq = list(ordering) if ordering is not None else (["p"] * Z + ["n"] * N)
        free_v = mp.mpf(1)
        for x in seq:
            free_v *= tr_p if x == "p" else tr_n
        atom_v = free_v
        for x, y in zip(seq, seq[1:]):
            bkey = "pp" if x == y == "p" else ("nn" if x == y == "n" else "pn")
            atom_v *= b_map[bkey]
        return free_v, atom_v, free_v - atom_v


def frac_to_mpf(val: F):
    """Convert an exact `Fraction` to `mpmath.mpf` at the active working precision."""
    return mp.mpf(val.numerator) / mp.mpf(val.denominator)


def evaluate_convergence_profile(
    Z: int,
    N: int,
    *,
    orders: tuple[int, ...] = (2, 3, 4, 6, 8, 12, 16, 20, 24),
    work_dps: int = 95,
    out_dps: int = 80,
) -> dict[str, object]:
    """Evaluate 85+-dps convergence of eps-partial sums, hbar_q-partial sums,
    normaliser-cleared partial sums, and diagonal Pade approximants at q_0."""
    from q_parameter import q_at
    from qou_substrate.divided_power import to_hurwitz_int

    K_max = max(orders)
    free_s, atom_s = block_bond_product_series(Z, N, K_max)
    a_ser = psub(free_s, atom_s)
    c_hbar = eps_to_hbar_coeffs(a_ser)

    # Normaliser-cleared numerator: multiply by (1 + q^2)^{3A + A - 1}
    A = Z + N
    pow_norm = 3 * A + max(0, A - 1)
    one_p_q2 = ([F(2), F(2), F(1)] + [F(0)] * max(0, K_max - 2))[: K_max + 1]
    norm_poly = [F(1)] + [F(0)] * K_max
    for _ in range(pow_norm):
        norm_poly = pmul(norm_poly, one_p_q2, K_max)
    cleared_a = pmul(a_ser, norm_poly, K_max)

    # Check divided-power Hurwitz lift on scaled integer prefix (k <= 4, scale 3 * 2^{2A+4})
    scale_int = 3 * (1 << (2 * A + 4))
    scaled_prefix = [a_ser[k] * scale_int for k in range(min(5, K_max + 1))]
    if all(x.denominator == 1 for x in scaled_prefix):
        hurwitz_prefix = to_hurwitz_int([int(x) for x in scaled_prefix])
    else:
        hurwitz_prefix = []

    with mp.workdps(work_dps):
        q0 = q_at(work_dps)
        eps0 = q0 - mp.mpf(1)
        hbar0 = mp.mpf(1) - mp.mpf(1) / q0
        _, _, exact_dt = exact_product_eval_mp(Z, N, q0, dps=work_dps)
        norm_val = (mp.mpf(1) + q0 ** 2) ** pow_norm
        a_mp = [frac_to_mpf(x) for x in a_ser]
        c_mp = [frac_to_mpf(x) for x in c_hbar]
        clr_mp = [frac_to_mpf(x) for x in cleared_a]

        growth_ratios: dict[str, str] = {}
        for k in range(1, min(16, K_max)):
            if a_ser[k] != 0:
                growth_ratios[str(k)] = mp.nstr(abs(a_mp[k + 1] / a_mp[k]), 20)

        order_rows: dict[str, dict[str, str]] = {}
        for K in orders:
            ps_eps = sum((a_mp[j] * (eps0 ** j) for j in range(K + 1)), mp.mpf(0))
            ps_hb = sum((c_mp[j] * (hbar0 ** j) for j in range(K + 1)), mp.mpf(0))
            ps_clr = sum((clr_mp[j] * (eps0 ** j) for j in range(K + 1)), mp.mpf(0)) / norm_val
            lp = K // 2
            mp_deg = K - lp
            try:
                p_coef, q_coef = mp.pade(a_mp[: K + 1], lp, mp_deg)
                pade_v = mp.polyval(list(reversed(p_coef)), eps0) / mp.polyval(
                    list(reversed(q_coef)), eps0
                )
                pade_err = mp.nstr(abs(pade_v - exact_dt), 25)
                pade_str = mp.nstr(pade_v, out_dps)
            except Exception:
                pade_err = "singular"
                pade_str = "singular"
            order_rows[str(K)] = {
                "eps_partial_sum": mp.nstr(ps_eps, out_dps),
                "eps_abs_error": mp.nstr(abs(ps_eps - exact_dt), 25),
                "hbar_partial_sum": mp.nstr(ps_hb, out_dps),
                "hbar_abs_error": mp.nstr(abs(ps_hb - exact_dt), 25),
                "normaliser_cleared_abs_error": mp.nstr(abs(ps_clr - exact_dt), 25),
                f"pade_{lp}_{mp_deg}_value": pade_str,
                f"pade_{lp}_{mp_deg}_abs_error": pade_err,
            }

        return {
            "Z": Z,
            "N": N,
            "A": A,
            "exact_delta_tr_q0": mp.nstr(exact_dt, out_dps),
            "q0": mp.nstr(q0, out_dps),
            "eps0": mp.nstr(eps0, out_dps),
            "hbar0": mp.nstr(hbar0, out_dps),
            "analytic_convergence_radius_eps": "1",
            "nearest_pole_eps": "-1 (q = 0, |eps| = 1); normaliser poles -1 +/- i (q = +/- i, |eps| = sqrt(2))",
            "abs_ratio_a_k_plus_1_over_a_k": growth_ratios,
            "hurwitz_scaled_prefix_k0_4": [str(x) for x in hurwitz_prefix],
            "hurwitz_scale_factor": str(scale_int),
            "orders": order_rows,
        }


__all__ = [
    "binom_int",
    "pmul",
    "padd",
    "psub",
    "pdiv",
    "series_q_inv",
    "series_h",
    "series_delta",
    "letter_d_series",
    "normaliser_inv_series",
    "cycle_factorized_word_expansion",
    "cycle_factorized_trace_expansion",
    "eps_to_hbar_coeffs",
    "eps_to_quotient_shift_coeffs",
    "delta_trace_jet_summary",
    "one_nucleon_exact_series",
    "canonical_bond_series",
    "block_bond_product_series",
    "exact_word_eval_mp",
    "exact_product_eval_mp",
    "evaluate_convergence_profile",
]
