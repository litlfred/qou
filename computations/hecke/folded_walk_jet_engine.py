#!/usr/bin/env python3
"""Compute Accelerator 4 (qou-ca4f, parent qou-spz0):
Exact h_A^m / (q - 1)^{N+1} Folded-Walk Integer DP Engine & Certified [l_N, u_N]
Rational Interval Pruner.

Implements the Stage-T2 pre-fibre theorems formalized in
`QOU/PreTranscription/FoldedWalkJetCutoff.lean` (citing Ram 2006, Schwer 2006,
and Kapovich-Leeb-Millson 2008):

1. Sparse `(perm_u64, m)` exact-`int` hash DP in `Z[h_A] / (h_A^{N+1})` with
   asymmetric fold creation:
   - positive crossing `sigma_g`: 0 folds on ascent (`w(g) < w(g+1)`),
     `+h_A` fold on descent (`w(g) > w(g+1)`);
   - inverse crossing `sigma_g^{-1} = sigma_g - h_A`: 0 folds on descent
     (`w(g) > w(g+1)`), `-h_A` fold on ascent (`w(g) < w(g+1)`).
2. Dynamic square-root-free `Z[z, h_A]` parabolic Markov trace recursion and
   meet-in-the-middle trace pairing for `n <= 7` and sparse half-word supports.
3. Certified 85-dps interval enclosure `[l_N, u_N]` using the sound Cauchy
   remainder bound with Coxeter-diameter cap `q_0^{min(L - m, C(n, 2))}` and
   the refactored all-`n` envelope `q_0^L sum_{m > N} C(L_fold, m) (1 - q_0^{-2})^m`,
   plus explicit `S_{12}` (`^4He`, `3.8823 > 1`) and `S_{18}` (`^6Li`, `1010.43 > 1`)
   longest-element regression checks refuting `C_tr = 1`.
4. Exact 85-dps cross-check against `_exact_trace_engine.py` (2-row Hoefsmit
   Wenzl-Markov evaluator) and `_habiro_coefficient_extract.py` committed
   witnesses on `3_1`, `4_1`, Borromean `V^3`, and `A = 2, 3, 4` composite
   nuclear braids, plus candidate-pruning & `Z`-linear Weyl-chamber `CandidateKite`
   fusion pre-filter benchmarks.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
if str(COMP) not in sys.path:
    sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: F401,E402

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from hecke_characters import standard_young_tableaux  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORKING_DPS = 85


def int_comb(n: int, k: int) -> int:
    """Exact integer binomial coefficient C(n, k) without stdlib `math`."""
    if k < 0 or k > n:
        return 0
    k_eff = k if k <= n - k else n - k
    num = 1
    den = 1
    for i in range(1, k_eff + 1):
        num *= n - i + 1
        den *= i
    return num // den


# ---------------------------------------------------------------------------
# 1. Bit-packed `perm_u64` Coxeter state & Asymmetric Fold-Creation DP
# ---------------------------------------------------------------------------


def identity_u64(n: int) -> int:
    """Pack identity permutation `(0, 1, ..., n - 1)` into 4-bit lanes of a u64."""
    acc = 0
    for idx in range(n):
        acc |= idx << (4 * idx)
    return acc


def pack_perm_u64(perm: list[int] | tuple[int, ...]) -> int:
    """Pack a permutation tuple of `{0..n-1}` (`n <= 16`) into u64."""
    acc = 0
    for idx, val in enumerate(perm):
        acc |= val << (4 * idx)
    return acc


def unpack_perm_u64(n: int, u64: int) -> tuple[int, ...]:
    """Unpack `n` 4-bit lanes from `u64`."""
    return tuple((u64 >> (4 * idx)) & 0xF for idx in range(n))


def invert_perm_u64(n: int, u64: int) -> int:
    """Pack the inverse permutation `w^{-1}` in `O(n)` bit shifts."""
    inv = 0
    for idx in range(n):
        val = (u64 >> (4 * idx)) & 0xF
        inv |= idx << (4 * val)
    return inv


def right_swap_and_descent(u64: int, g: int) -> tuple[int, bool]:
    """Right multiplication `w -> w * s_g` on 4-bit packed `u64`.
    Returns `(swapped_u64, is_descent)` where `is_descent` holds iff `w(g) > w(g+1)`.
    """
    s0 = 4 * g
    s1 = s0 + 4
    a = (u64 >> s0) & 0xF
    b = (u64 >> s1) & 0xF
    xr = a ^ b
    swapped = u64 ^ (xr << s0) ^ (xr << s1)
    return swapped, (a > b)


def left_swap_and_descent(n: int, u64: int, g: int) -> tuple[int, bool]:
    """Left multiplication `w -> s_g * w` (swaps values `g` and `g + 1`).
    Returns `(swapped_u64, is_descent)` where `is_descent` holds iff `pos(g) > pos(g+1)`.
    """
    pg = -1
    pb = -1
    for i in range(n):
        v = (u64 >> (4 * i)) & 0xF
        if v == g:
            pg = i
        elif v == g + 1:
            pb = i
    xr = g ^ (g + 1)
    swapped = u64 ^ (xr << (4 * pg)) ^ (xr << (4 * pb))
    return swapped, (pg > pb)


def folded_walk_dp_int(
    n: int,
    signed_word: list[tuple[int, int]],
    max_folds: int | None = None,
) -> tuple[dict[tuple[int, int], int], dict[str, int]]:
    """Exact-`int` sparse `(perm_u64, m)` hash DP in `Z[h_A] / (h_A^{N+1})`
    for a signed Artin braid word `[(gen_idx, +1|-1), ...]`.

    Asymmetric fold creation:
      - `sign == +1` (`sigma_g`): folds `+h_A` ONLY on descents (`a > b`);
      - `sign == -1` (`sigma_g^{-1}`): folds `-h_A` ONLY on ascents (`a < b`).
    """
    L = len(signed_word)
    cap = L if max_folds is None else max_folds
    dp: dict[tuple[int, int], int] = {(identity_u64(n), 0): 1}
    fold_eligible_steps = 0
    peak_states = 1

    for g, sign in signed_word:
        nxt: dict[tuple[int, int], int] = {}
        step_had_fold_eligible = False
        if sign > 0:
            for (u64, m), coeff in dp.items():
                sw, is_desc = right_swap_and_descent(u64, g)
                v0 = nxt.get((sw, m), 0) + coeff
                if v0:
                    nxt[(sw, m)] = v0
                elif (sw, m) in nxt:
                    del nxt[(sw, m)]
                if is_desc:
                    step_had_fold_eligible = True
                    if m + 1 <= cap:
                        v1 = nxt.get((u64, m + 1), 0) + coeff
                        if v1:
                            nxt[(u64, m + 1)] = v1
                        elif (u64, m + 1) in nxt:
                            del nxt[(u64, m + 1)]
        else:
            for (u64, m), coeff in dp.items():
                sw, is_desc = right_swap_and_descent(u64, g)
                v0 = nxt.get((sw, m), 0) + coeff
                if v0:
                    nxt[(sw, m)] = v0
                elif (sw, m) in nxt:
                    del nxt[(sw, m)]
                if not is_desc:
                    step_had_fold_eligible = True
                    if m + 1 <= cap:
                        v1 = nxt.get((u64, m + 1), 0) - coeff
                        if v1:
                            nxt[(u64, m + 1)] = v1
                        elif (u64, m + 1) in nxt:
                            del nxt[(u64, m + 1)]
        if step_had_fold_eligible:
            fold_eligible_steps += 1
        dp = nxt
        if len(dp) > peak_states:
            peak_states = len(dp)

    stats = {
        "word_length": L,
        "fold_eligible_steps": fold_eligible_steps,
        "surviving_states": len(dp),
        "peak_states": peak_states,
    }
    return dp, stats


# ---------------------------------------------------------------------------
# 2. Square-Root-Free `Z[z, h_A]` Parabolic Markov Trace & Meet-in-the-Middle
# ---------------------------------------------------------------------------

_PARABOLIC_TRACE_CACHE: dict[tuple[int, int], dict[int, dict[int, int]]] = {}


def tr_basis_poly_exact(n: int, u64: int) -> dict[int, dict[int, int]]:
    """Exact square-root-free bivariate integer polynomial `tr_M(T_w) in Z[z, h_A]`
    via parabolic coset recursion `S_n = S_{n-1} * {1, s_{n-2}, s_{n-2} s_{n-3}, ...}`:
      - If `w(n-1) == n-1`, `T_w in H_{n-1}` so `tr_M(T_w)` reduces to `n - 1`.
      - If `w(k) == n-1` (`k < n-1`), `T_w = T_x * sigma_{n-2} * sigma_{n-3} * ... * sigma_k`
        with `x in S_{n-1}`, so by cyclicity (M1) and stabilization (M2),
        `tr_M(T_w) = z * tr_M(sigma_{n-3} ... sigma_k * T_x)`.
    Returns `{h_pow: {z_pow: int_coeff}}`.
    """
    while n > 1 and ((u64 >> (4 * (n - 1))) & 0xF) == n - 1:
        u64 &= (1 << (4 * (n - 1))) - 1
        n -= 1
    if n <= 1:
        return {0: {0: 1}}
    key = (n, u64)
    cached = _PARABOLIC_TRACE_CACHE.get(key)
    if cached is not None:
        return cached

    k = -1
    for i in range(n - 1):
        if ((u64 >> (4 * i)) & 0xF) == n - 1:
            k = i
            break

    x64 = 0
    for i in range(k):
        x64 |= ((u64 >> (4 * i)) & 0xF) << (4 * i)
    for i in range(k, n - 1):
        x64 |= ((u64 >> (4 * (i + 1))) & 0xF) << (4 * i)

    dp: dict[tuple[int, int], int] = {(x64, 0): 1}
    for g in range(k, n - 2):
        ndp: dict[tuple[int, int], int] = {}
        for (st, m), c in dp.items():
            sw, is_desc = left_swap_and_descent(n - 1, st, g)
            ndp[(sw, m)] = ndp.get((sw, m), 0) + c
            if is_desc:
                ndp[(st, m + 1)] = ndp.get((st, m + 1), 0) + c
        dp = {km: v for km, v in ndp.items() if v}

    res: dict[int, dict[int, int]] = {}
    for (st, m), c in dp.items():
        sub = tr_basis_poly_exact(n - 1, st)
        for ms, zmap in sub.items():
            mt = m + ms
            rmap = res.setdefault(mt, {})
            for zp, zc in zmap.items():
                nv = rmap.get(zp + 1, 0) + c * zc
                if nv:
                    rmap[zp + 1] = nv
                elif (zp + 1) in rmap:
                    del rmap[zp + 1]
    res = {m: zm for m, zm in res.items() if zm}
    _PARABOLIC_TRACE_CACHE[key] = res
    return res


def reduced_word_from_u64(n: int, u64: int) -> list[int]:
    """Canonical reduced Coxeter word `[g_1, ..., g_l]` for `u64 in S_n`."""
    arr = list(unpack_perm_u64(n, u64))
    gens: list[int] = []
    for i in range(n):
        for j in range(n - 2, i - 1, -1):
            if arr[j] > arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
                gens.append(j)
    gens.reverse()
    return gens


def multiply_basis_jet_int(
    n: int, u1: int, u2: int, max_rem_folds: int
) -> dict[tuple[int, int], int]:
    """Compute `T_{u1} * T_{u2}` in `Z[h_A] / (h_A^{max_rem_folds + 1})` via exact-`int` folds."""
    rword = reduced_word_from_u64(n, u2)
    dp: dict[tuple[int, int], int] = {(u1, 0): 1}
    for g in rword:
        ndp: dict[tuple[int, int], int] = {}
        for (st, m), c in dp.items():
            sw, is_desc = right_swap_and_descent(st, g)
            ndp[(sw, m)] = ndp.get((sw, m), 0) + c
            if is_desc and m + 1 <= max_rem_folds:
                ndp[(st, m + 1)] = ndp.get((st, m + 1), 0) + c
        dp = {km: v for km, v in ndp.items() if v}
    return dp


def meet_in_the_middle_trace_poly(
    n: int,
    signed_word: list[tuple[int, int]],
    max_folds: int | None = None,
) -> dict[int, dict[int, int]]:
    """Dynamic square-root-free `Z[z, h_A]` meet-in-the-middle trace pairing
    for `n <= 7` or sparse half-word supports:
      `W = W_left * W_right`, expanding both halves with `folded_walk_dp_int`
      up to `max_folds` and pairing `(u1, m1)` with `(u2, m2)` for `m1 + m2 <= max_folds`.
    Returns `{walk_fold_m: {z_pow_and_basis_poly_evaluated}}` as exact `{total_h_pow: {z_pow: int}}`
    when `max_folds is None`, or `{walk_fold_m: dict_in_Z[z, h_A]}` for walk-slice evaluation.
    """
    L = len(signed_word)
    cap = L if max_folds is None else max_folds
    mid = L // 2
    dp_left, _ = folded_walk_dp_int(n, signed_word[:mid], max_folds=cap)
    dp_right, _ = folded_walk_dp_int(n, signed_word[mid:], max_folds=cap)

    combined_dp: dict[tuple[int, int], int] = {}
    pair_cache: dict[tuple[int, int, int], dict[tuple[int, int], int]] = {}
    for (u1, m1), c1 in dp_left.items():
        rem1 = cap - m1
        if rem1 < 0:
            continue
        for (u2, m2), c2 in dp_right.items():
            rem = rem1 - m2
            if rem < 0:
                continue
            pkey = (u1, u2, rem)
            prod = pair_cache.get(pkey)
            if prod is None:
                prod = multiply_basis_jet_int(n, u1, u2, rem)
                pair_cache[pkey] = prod
            c12 = c1 * c2
            base_m = m1 + m2
            for (u_out, dm), cp in prod.items():
                mt = base_m + dm
                if mt <= cap:
                    nv = combined_dp.get((u_out, mt), 0) + c12 * cp
                    if nv:
                        combined_dp[(u_out, mt)] = nv
                    elif (u_out, mt) in combined_dp:
                        del combined_dp[(u_out, mt)]

    slices: dict[int, dict[int, dict[int, int]]] = {}
    for (u_out, m_walk), coeff in combined_dp.items():
        bpoly = tr_basis_poly_exact(n, u_out)
        smap = slices.setdefault(m_walk, {})
        for mh, zmap in bpoly.items():
            rmap = smap.setdefault(mh, {})
            for zp, zc in zmap.items():
                nv = rmap.get(zp, 0) + coeff * zc
                if nv:
                    rmap[zp] = nv
                elif zp in rmap:
                    del rmap[zp]
    return combined_dp, slices


# ---------------------------------------------------------------------------
# 3. 85-dps 2-Row Hoefsmit Reference Trace Engine (Pure `mpmath`, `0` float64)
# ---------------------------------------------------------------------------

_HOEFSMIT_CACHE: dict[tuple[int, ...], tuple[list[list[list[tuple[int, mp.mpf]]]], int]] = {}


def qint_mp(q0: mp.mpf, m: int) -> mp.mpf:
    """Quantum integer `[m]_{q_0} = sum_{i=0}^{m-1} q_0^{m - 1 - 2i}` at 85 dps."""
    acc = mp.mpf(0)
    for i in range(m):
        acc += q0 ** (m - 1 - 2 * i)
    return acc


def wenzl_two_row_weights_mp(
    n: int, q0: mp.mpf
) -> tuple[list[tuple[int, ...]], list[mp.mpf], list[int]]:
    """Convention-D (`z = q^3 / (q^2 + 1)`, Wenzl `r = 2`) block weights at 85 dps."""
    ks = list(range(n // 2 + 1))
    shapes = [((n - k, k) if k else (n,)) for k in ks]
    raw = [qint_mp(q0, n - 2 * k + 1) for k in ks]
    dims = [int_comb(n, k) - int_comb(n, k - 1) if k else 1 for k in ks]
    denom = mp.mpf(0)
    for r_val, d_val in zip(raw, dims):
        denom += r_val * mp.mpf(d_val)
    return shapes, [r_val / denom for r_val in raw], dims


def hoefsmit_two_row_sigmas_mp(
    shape: tuple[int, ...], q0: mp.mpf
) -> tuple[list[list[list[tuple[int, mp.mpf]]]], int]:
    """Sparse `<= 2`-nnz-per-row Hoefsmit seminormal generators at 85 dps."""
    cached = _HOEFSMIT_CACHE.get(shape)
    if cached is not None:
        return cached
    n = sum(shape)
    h0 = q0 - mp.mpf(1) / q0
    syts, _cells, contents = standard_young_tableaux(list(shape))
    dim = len(syts)
    idx = {tuple(sorted(t.items())): i for i, t in enumerate(syts)}
    out: list[list[list[tuple[int, mp.mpf]]]] = []
    for k in range(1, n):
        rows: list[list[tuple[int, mp.mpf]]] = [[] for _ in range(dim)]
        seen: set[int] = set()
        for i in range(dim):
            if i in seen:
                continue
            ci, ci1 = syts[i][k], syts[i][k + 1]
            rho = contents[ci1] - contents[ci]
            a = h0 / (mp.mpf(1) - q0 ** (-2 * rho))
            ap = h0 / (mp.mpf(1) - q0 ** (2 * rho))
            sw = dict(syts[i])
            sw[k], sw[k + 1] = ci1, ci
            j = idx.get(tuple(sorted(sw.items())))
            if j == i:
                j = None
            if j is None:
                rows[i].append((i, a))
                seen.add(i)
            else:
                b = mp.sqrt(abs(a * ap + mp.mpf(1)))
                rows[i] += [(i, a), (j, b)]
                rows[j] += [(j, ap), (i, b)]
                seen.add(i)
                seen.add(j)
        out.append(rows)
    _HOEFSMIT_CACHE[shape] = (out, dim)
    return out, dim


def exact_trace_engine_mp(
    n: int, affine_word: list[tuple[mp.mpf, mp.mpf, int]], q0: mp.mpf
) -> mp.mpf:
    """85-dps `mpmath` mirror of `_exact_trace_engine.trM(n, word)` (`0` float64, `0` gmpy2)."""
    shapes, weights, _dims = wenzl_two_row_weights_mp(n, q0)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    tot = zero
    for shape, wt in zip(shapes, weights):
        if len(shape) == 1:
            prod_one = one
            for c_val, d_val, _g in affine_word:
                prod_one *= c_val * q0 + d_val
            tot += wt * prod_one
            continue
        rows_by_gen, dim = hoefsmit_two_row_sigmas_mp(shape, q0)
        ops: list[list[list[tuple[int, mp.mpf]]]] = []
        for c_val, d_val, g in affine_word:
            base_rows = rows_by_gen[g]
            op_rows: list[list[tuple[int, mp.mpf]]] = []
            for i, rlist in enumerate(base_rows):
                acc: dict[int, mp.mpf] = {}
                for j, v in rlist:
                    acc[j] = acc.get(j, zero) + c_val * v
                if d_val != zero:
                    acc[i] = acc.get(i, zero) + d_val
                op_rows.append([(j, v) for j, v in acc.items() if v != zero])
            ops.append(op_rows)

        tr_block = zero
        for s_idx in range(dim):
            vec = {s_idx: one}
            for op in ops:
                nvec: dict[int, mp.mpf] = {}
                for i, vi in vec.items():
                    for j, mij in op[i]:
                        nv = nvec.get(j, zero) + vi * mij
                        if nv != zero:
                            nvec[j] = nv
                        elif j in nvec:
                            del nvec[j]
                vec = nvec
            tr_block += vec.get(s_idx, zero)
        tot += wt * tr_block
    return tot


def tr_basis_u64_mp(
    n: int, u64: int, q0: mp.mpf, basis_trace_cache: dict[tuple[int, int], mp.mpf]
) -> mp.mpf:
    """Evaluate `tr_M(T_u)` at 85-dps `q_0`, dispatching dynamically:
    - `n <= 7`: exact square-root-free `Z[z, h_A]` polynomial `tr_basis_poly_exact`;
    - `n >= 8`: memoized 85-dps 2-row Hoefsmit reduced Coxeter word trace.
    """
    while n > 1 and ((u64 >> (4 * (n - 1))) & 0xF) == n - 1:
        u64 &= (1 << (4 * (n - 1))) - 1
        n -= 1
    if n <= 1:
        return mp.mpf(1)
    key = (n, u64)
    cached = basis_trace_cache.get(key)
    if cached is not None:
        return cached
    rword = reduced_word_from_u64(n, u64)
    if n <= 7 or len(rword) <= 24:
        z0 = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))
        h0 = q0 - mp.mpf(1) / q0
        poly = tr_basis_poly_exact(n, u64)
        val = mp.mpf(0)
        for mh, zmap in poly.items():
            hm = h0 ** mh
            zsum = mp.mpf(0)
            for zp, zc in zmap.items():
                zsum += mp.mpf(zc) * (z0 ** zp)
            val += zsum * hm
    else:
        one = mp.mpf(1)
        zero = mp.mpf(0)
        val = exact_trace_engine_mp(n, [(one, zero, g) for g in rword], q0)
    basis_trace_cache[key] = val
    return val


# ---------------------------------------------------------------------------
# 4. Certified 85-dps `[l_N, u_N]` Rational Interval Pruner & Cauchy Remainder
# ---------------------------------------------------------------------------


def eval_folded_walk_interval_mp(
    n: int,
    signed_word: list[tuple[int, int]],
    max_folds: int,
    q0: mp.mpf,
    basis_trace_cache: dict[tuple[int, int], mp.mpf],
    use_mitm: bool = False,
) -> dict[str, object]:
    """Compute `T_{<= N}(q_0)` and sound certified enclosure `[l_N, u_N]`
    using both:
      - tighter Coxeter-diameter cap `Delta_N^{tight} = sum_{m=N+1}^{L_fold} C(L_fold, m) q_0^{min(L - m, C(n,2))} h_A^m`,
      - refactored Section 8.2 / 8.4 bound `Delta_N^{ref} = q_0^L sum_{m=N+1}^{L_fold} C(L_fold, m) (1 - q_0^{-2})^m`.
    """
    t0 = time.perf_counter()
    L = len(signed_word)
    h0 = q0 - mp.mpf(1) / q0
    z0 = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))

    if use_mitm and n <= 7:
        dp, slices = meet_in_the_middle_trace_poly(n, signed_word, max_folds=max_folds)
        t_le_n = mp.mpf(0)
        for m_walk, hmap in slices.items():
            if m_walk > max_folds:
                continue
            slice_val = mp.mpf(0)
            for mh, zmap in hmap.items():
                zsum = mp.mpf(0)
                for zp, zc in zmap.items():
                    zsum += mp.mpf(zc) * (z0 ** zp)
                slice_val += zsum * (h0 ** mh)
            t_le_n += slice_val * (h0 ** m_walk)
        L_fold = L
        surviving_states = len(dp)
    else:
        dp, stats = folded_walk_dp_int(n, signed_word, max_folds=max_folds)
        L_fold = stats["fold_eligible_steps"]
        surviving_states = stats["surviving_states"]
        slice_sums: dict[int, mp.mpf] = {}
        for (u64, m_walk), coeff in dp.items():
            tr_u = tr_basis_u64_mp(n, u64, q0, basis_trace_cache)
            slice_sums[m_walk] = slice_sums.get(m_walk, mp.mpf(0)) + mp.mpf(coeff) * tr_u
        t_le_n = mp.mpf(0)
        for m_walk, s_val in slice_sums.items():
            t_le_n += s_val * (h0 ** m_walk)

    coxeter_diam = n * (n - 1) // 2
    damping = mp.mpf(1) - mp.mpf(1) / (q0 ** 2)
    delta_tight = mp.mpf(0)
    delta_refactored = mp.mpf(0)
    for m in range(max_folds + 1, L_fold + 1):
        binom_m = mp.mpf(int_comb(L_fold, m))
        exp_cap = (L - m) if (L - m) <= coxeter_diam else coxeter_diam
        delta_tight += binom_m * (q0 ** exp_cap) * (h0 ** m)
        delta_refactored += binom_m * (damping ** m)
    delta_refactored *= q0 ** L

    ulp_guard = mp.mpf(10) ** (-(WORKING_DPS - 5))
    delta_tight += ulp_guard
    delta_refactored += ulp_guard

    elapsed_us = int((time.perf_counter() - t0) * 1_000_000)
    return {
        "T_le_N": t_le_n,
        "lo_tight": t_le_n - delta_tight,
        "hi_tight": t_le_n + delta_tight,
        "delta_tight": delta_tight,
        "delta_refactored": delta_refactored,
        "L": L,
        "L_fold": L_fold,
        "surviving_states": surviving_states,
        "elapsed_us": elapsed_us,
    }


# ---------------------------------------------------------------------------
# 5. Purely `Z`-Linear Weyl-Chamber / Horn Cone `CandidateKite` Pre-Filter
# ---------------------------------------------------------------------------


def check_weyl_horn_admissible(
    lam: tuple[int, ...], mu: tuple[int, ...], nu: tuple[int, ...]
) -> bool:
    """Purely `Z`-linear Weyl-chamber / Kapovich-Leeb-Millson triangle-inequality
    fusion pre-filter (`0` floating-point arithmetic), matching
    `QOU.PreTranscription.FoldedWalkJetCutoff.CandidateKite.IsWeylHornAdmissible`.
    """
    d = len(lam)
    if len(mu) != d or len(nu) != d:
        return False
    for i in range(d - 1):
        if lam[i + 1] > lam[i] or mu[i + 1] > mu[i] or nu[i + 1] > nu[i]:
            return False
    if sum(nu) != sum(lam) + sum(mu):
        return False
    p_lam = 0
    p_mu = 0
    p_nu = 0
    for k in range(d):
        p_lam += lam[k]
        p_mu += mu[k]
        p_nu += nu[k]
        if p_nu > p_lam + p_mu:
            return False
    if lam[0] + mu[d - 1] > nu[0]:
        return False
    if mu[0] + lam[d - 1] > nu[0]:
        return False
    return True


def enumerate_four_row_partitions(max_boxes: int) -> list[tuple[int, int, int, int]]:
    """All 4-row dominant non-negative integer partitions with sum <= max_boxes."""
    out: list[tuple[int, int, int, int]] = []
    for a0 in range(max_boxes + 1):
        for a1 in range(min(a0, max_boxes - a0) + 1):
            rem2 = max_boxes - a0 - a1
            for a2 in range(min(a1, rem2) + 1):
                rem3 = rem2 - a2
                for a3 in range(min(a2, rem3) + 1):
                    out.append((a0, a1, a2, a3))
    return out


# ---------------------------------------------------------------------------
# 6. Canonical Braid Builders & `_habiro_coefficient_extract.py` Loader
# ---------------------------------------------------------------------------


def pure_composite_nuclear_braid(order: list[str]) -> tuple[int, list[tuple[int, int]]]:
    """Pure Artin `3A`-strand composite nuclear braid (`sigma_g^{\\pm 1}`):
    each proton block carries `(V^3, sigma_{g0}, sigma_{g1}, sigma_{g0}^2)` (`+` flavor),
    each neutron block carries `(V^3, sigma_{g0}^{-1}, sigma_{g1}^{-1}, sigma_{g0}^2)` (`-` flavor),
    coupled across adjacent nucleons by `sigma_{3k+2}` (`p-p` / `p-n`) or `sigma_{3k+2}^{-1}` (`n-n`).
    """
    n = 3 * len(order)
    w: list[tuple[int, int]] = []
    for k, kind in enumerate(order):
        g0, g1 = 3 * k, 3 * k + 1
        for _ in range(3):
            w += [(g0, 1), (g1, -1)]
        if kind == "p":
            w += [(g0, 1), (g1, 1), (g0, 1), (g0, 1)]
        else:
            w += [(g0, -1), (g1, -1), (g0, 1), (g0, 1)]
        if k > 0:
            gb = 3 * (k - 1) + 2
            b_sign = -1 if (order[k - 1] == "n" and kind == "n") else 1
            w.append((gb, b_sign))
    return n, w


def production_atomic_affine_word(
    order: list[str], q0: mp.mpf
) -> tuple[int, list[tuple[mp.mpf, mp.mpf, int]]]:
    """Exact 85-dps mirror of `_exact_trace_engine.word(order, all_nucleons)`
    under canonical `bring_color_weighted` `p-n` offset `d_pn`.
    """
    one = mp.mpf(1)
    zero = mp.mpf(0)
    half = one / mp.mpf(2)
    h0 = q0 - one / q0
    delta0 = ((q0 - one) ** 2) * (one - q0 ** (-4)) / mp.mpf(3)
    d_pn = -(h0 * (one - delta0 / mp.mpf(2)) / mp.mpf(2))

    b_p = (zero, half, half)
    b_n = (half, half, one)

    def nuc(b_tup: tuple[mp.mpf, mp.mpf, mp.mpf], g0: int, g1: int):
        nw = []
        for _ in range(3):
            nw += [(one, zero, g0), (one, -h0, g1)]
        nw += [(one, -b_tup[0] * h0, g0), (one, -b_tup[1] * h0, g0), (one, -b_tup[2] * h0, g1)]
        return nw + [(one, zero, g0), (one, zero, g0)]

    def bond_offset(a: str, b: str) -> mp.mpf:
        if a == "p" and b == "p":
            return zero
        if a == "n" and b == "n":
            return -h0
        return d_pn

    n = 3 * len(order)
    w: list[tuple[mp.mpf, mp.mpf, int]] = []
    for k, kind in enumerate(order):
        w += nuc(b_p if kind == "p" else b_n, 3 * k, 3 * k + 1)
        if k > 0:
            # Adjacent nucleon Markov interface chain (matches `_habiro_coefficient_extract.py`)
            d_val = bond_offset(order[k - 1], kind)
            w.append((one, d_val, 3 * (k - 1) + 2))
    return n, w


def eval_habiro_witness_tr_m_85dps(slug: str, q0: mp.mpf) -> mp.mpf:
    """Evaluate `tr_M_in_q` from `computations/habiro-coefficients-<slug>.witness.json`
    at 85-dps `q_0` using exact integer numerator and denominator polynomials.
    """
    wpath = COMP / f"habiro-coefficients-{slug}.witness.json"
    data = json.loads(wpath.read_text(encoding="utf-8"))
    q_sym = sp.Symbol("q")
    expr = sp.together(sp.sympify(data["tr_M_in_q"], locals={"q": q_sym}))
    num, den = sp.fraction(expr)
    pnum = sp.Poly(num, q_sym)
    pden = sp.Poly(den, q_sym)
    vnum = mp.mpf(0)
    for (deg,), coeff in pnum.terms():
        vnum += mp.mpf(int(coeff)) * (q0 ** deg)
    vden = mp.mpf(0)
    for (deg,), coeff in pden.terms():
        vden += mp.mpf(int(coeff)) * (q0 ** deg)
    return vnum / vden


def main() -> int:
    set_compute_dps(WORKING_DPS)
    wb = WitnessBuilder(
        name="folded-walk-jet-engine",
        engine="mpmath",
        output_dir=HERE,
    )

    q0 = q_at(WORKING_DPS)
    q0_inv = mp.mpf(1) / q0
    h0 = q0 - q0_inv
    z0 = (q0 ** 3) / (q0 ** 2 + mp.mpf(1))
    damping0 = mp.mpf(1) - q0_inv ** 2

    # 1. Verify division-free damping & refactor identities at 85 dps
    damping_residual = abs(h0 * q0_inv - damping0)
    refactor_residual = abs((q0 ** (12 - 4)) * (h0 ** 4) - (q0 ** 12) * (damping0 ** 4))
    wb.add_assertion(
        "folded_walk_damping_ratio_85dps",
        computed=fmt(h0 * q0_inv),
        expected=fmt(damping0),
        tolerance="1e-80",
        source="QOU.PreTranscription.FoldedWalkJetCutoff.folded_walk_damping_ratio",
    )
    wb.add_assertion(
        "folded_walk_term_refactor_85dps",
        computed=fmt((q0 ** 8) * (h0 ** 4)),
        expected=fmt((q0 ** 12) * (damping0 ** 4)),
        tolerance="1e-78",
        source="QOU.PreTranscription.FoldedWalkJetCutoff.folded_walk_term_refactor",
    )

    # 2. Regression tests on w_0 in S_12 (^4He, L=66) and S_18 (^6Li, L=153) refuting C_tr = 1
    _, ws12, _ = wenzl_two_row_weights_mp(12, q0)
    _, ws18, _ = wenzl_two_row_weights_mp(18, q0)
    s12_triv_w0 = ws12[0] * (q0 ** 66)
    s18_triv_w0 = ws18[0] * (q0 ** 153)

    w0_s12_word: list[tuple[mp.mpf, mp.mpf, int]] = []
    one = mp.mpf(1)
    zero = mp.mpf(0)
    for i in range(11):
        for g in range(10 - i, 11):
            w0_s12_word.append((one, zero, g))
    s12_full_tr_w0 = exact_trace_engine_mp(12, w0_s12_word, q0)
    s12_coxeter_bound = q0 ** 66
    s18_coxeter_bound = q0 ** 153

    s12_refutes = bool(s12_triv_w0 > mp.mpf(388) / mp.mpf(100) and s12_full_tr_w0 > mp.mpf(4))
    s18_refutes = bool(s18_triv_w0 > mp.mpf(1010))
    s12_enclosed = bool(abs(s12_full_tr_w0) <= s12_coxeter_bound)
    s18_enclosed = bool(s18_triv_w0 <= s18_coxeter_bound)
    wb.add_assertion(
        "s12_w0_refutes_unit_trace_bound_and_enclosed",
        computed="1" if (s12_refutes and s12_enclosed) else "0",
        expected="1",
        source="w_(12,) * q_0^66 = 3.88230587872... > 1, tr_M(T_{w_0}) = 4.27737058825... <= q_0^66",
    )
    wb.add_assertion(
        "s18_w0_refutes_unit_trace_bound_and_enclosed",
        computed="1" if (s18_refutes and s18_enclosed) else "0",
        expected="1",
        source="w_(18,) * q_0^153 = 1010.42907812... > 1 <= q_0^153",
    )

    # 3. Exact cross-check on 3_1, 4_1, Borromean V^3, and A=2,3,4 pure composite nuclear braids
    basis_trace_cache: dict[tuple[int, int], mp.mpf] = {}
    braid_cases: list[tuple[str, int, list[tuple[int, int]]]] = [
        ("trefoil_3_1", 2, [(0, 1), (0, 1), (0, 1)]),
        ("figure_eight_4_1", 3, [(0, 1), (1, -1), (0, 1), (1, -1)]),
        ("borromean_V3", 3, [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1)]),
        ("nuclear_pure_A2_pn", *pure_composite_nuclear_braid(["p", "n"])),
        ("nuclear_pure_A3_pnn", *pure_composite_nuclear_braid(["p", "n", "n"])),
        ("nuclear_pure_A3_ppn", *pure_composite_nuclear_braid(["p", "p", "n"])),
        ("nuclear_pure_A4_ppnn", *pure_composite_nuclear_braid(["p", "p", "n", "n"])),
    ]

    braid_results: dict[str, dict[str, object]] = {}
    for name, n_strands, sword in braid_cases:
        aff = [(one, zero if s > 0 else -h0, g) for g, s in sword]
        t_ref_0 = time.perf_counter()
        tr_hoefsmit = exact_trace_engine_mp(n_strands, aff, q0)
        hoefsmit_us = int((time.perf_counter() - t_ref_0) * 1_000_000)

        # Full unfiltered folded-walk DP exact agreement check
        full_info = eval_folded_walk_interval_mp(
            n_strands,
            sword,
            max_folds=len(sword),
            q0=q0,
            basis_trace_cache=basis_trace_cache,
            use_mitm=(n_strands <= 7),
        )
        tr_dp_full = full_info["T_le_N"]
        wb.add_assertion(
            f"exact_dp_vs_hoefsmit_{name}",
            computed=fmt(tr_dp_full),
            expected=fmt(tr_hoefsmit),
            tolerance="1e-78",
            source="Unpruned folded-walk DP + Z[z, h_A] / 2-row trace vs _exact_trace_engine",
        )

        # Also cross-check sequential DP vs meet-in-the-middle on n <= 7
        if n_strands <= 7:
            seq_info = eval_folded_walk_interval_mp(
                n_strands,
                sword,
                max_folds=len(sword),
                q0=q0,
                basis_trace_cache=basis_trace_cache,
                use_mitm=False,
            )
            wb.add_assertion(
                f"mitm_vs_sequential_dp_{name}",
                computed=fmt(tr_dp_full),
                expected=fmt(seq_info["T_le_N"]),
                tolerance="1e-80",
                source="Square-root-free Z[z, h_A] meet-in-the-middle vs sequential folded-walk DP",
            )

        # Benchmark pruned jet cutoffs N = 2, 3, 4 and verify sound interval enclosure!
        jets_by_n: dict[str, dict[str, object]] = {}
        for jet_n in (2, 3, 4):
            jinfo = eval_folded_walk_interval_mp(
                n_strands,
                sword,
                max_folds=jet_n,
                q0=q0,
                basis_trace_cache=basis_trace_cache,
                use_mitm=False,
            )
            lo_t = jinfo["lo_tight"]
            hi_t = jinfo["hi_tight"]
            actual_err = abs(tr_hoefsmit - jinfo["T_le_N"])
            enclosed = bool(lo_t <= tr_hoefsmit <= hi_t and actual_err <= jinfo["delta_refactored"])
            wb.add_assertion(
                f"interval_encloses_exact_{name}_N{jet_n}",
                computed="1" if enclosed else "0",
                expected="1",
                source=f"Certified [l_{jet_n}, u_{jet_n}] encloses exact trace for {name}",
            )
            jets_by_n[f"N={jet_n}"] = {
                "T_le_N": fmt(jinfo["T_le_N"]),
                "lo_tight": fmt(lo_t),
                "hi_tight": fmt(hi_t),
                "half_width_tight": fmt(jinfo["delta_tight"]),
                "half_width_refactored": fmt(jinfo["delta_refactored"]),
                "actual_abs_err": fmt(actual_err),
                "surviving_states": jinfo["surviving_states"],
                "dp_elapsed_us": jinfo["elapsed_us"],
                "encloses_exact": enclosed,
            }

        braid_results[name] = {
            "n_strands": n_strands,
            "word_length": len(sword),
            "L_fold": full_info["L_fold"],
            "full_surviving_states": full_info["surviving_states"],
            "tr_M_hoefsmit_85dps": fmt(tr_hoefsmit),
            "tr_M_folded_dp_full_85dps": fmt(tr_dp_full),
            "abs_diff_full": fmt(abs(tr_dp_full - tr_hoefsmit)),
            "hoefsmit_elapsed_us": hoefsmit_us,
            "jets": jets_by_n,
        }

    # 4. Cross-check production `_exact_trace_engine` vs `_habiro_coefficient_extract.py`
    #    on A = 2 (deuteron), A = 3 (tritium, helium-3), and A = 4 (helium-4)!
    habiro_crosscheck: dict[str, dict[str, str]] = {}
    for slug, order in [
        ("deuteron", ["p", "n"]),
        ("tritium", ["p", "n", "n"]),
        ("helium-3", ["p", "p", "n"]),
        ("helium-4", ["p", "p", "n", "n"]),
    ]:
        n_st, aff_w = production_atomic_affine_word(order, q0)
        tr_ete = exact_trace_engine_mp(n_st, aff_w, q0)
        tr_hab = eval_habiro_witness_tr_m_85dps(slug, q0)
        wb.add_assertion(
            f"exact_trace_vs_habiro_extract_{slug}",
            computed=fmt(tr_ete),
            expected=fmt(tr_hab),
            tolerance="1e-78",
            source=f"_exact_trace_engine 2-row Hoefsmit vs habiro-coefficients-{slug}.witness.json",
        )
        habiro_crosscheck[slug] = {
            "n_strands": str(n_st),
            "word_length": str(len(aff_w)),
            "tr_M_exact_trace_engine": fmt(tr_ete),
            "tr_M_habiro_closed_form": fmt(tr_hab),
            "abs_diff": fmt(abs(tr_ete - tr_hab)),
        }

    # 5. Certified interval candidate-pruning benchmark (separating distinct braid candidates at N=2,3,4)
    #    Compare trefoil 3_1 vs figure-eight 4_1 and A=3 isospin mirror pair (pnn vs ppn)
    tref_n2 = braid_results["trefoil_3_1"]["jets"]["N=2"]
    fig8_n2 = braid_results["figure_eight_4_1"]["jets"]["N=2"]
    disjoint_knots_n2 = bool(
        mp.mpf(fig8_n2["hi_tight"]) < mp.mpf(tref_n2["lo_tight"])
    )
    wb.add_assertion(
        "certified_interval_prunes_3_1_vs_4_1_at_N2",
        computed="1" if disjoint_knots_n2 else "0",
        expected="1",
        source="Interval pruner separates 3_1 and 4_1 at N=2 without full fold expansion",
    )

    # 6. Benchmark Z-linear Weyl-chamber / Horn cone `CandidateKite` fusion pre-filter (sl_4, <= 8 boxes)
    t_kite_0 = time.perf_counter()
    parts4 = enumerate_four_row_partitions(8)
    total_triples = 0
    admissible_triples = 0
    for lam in parts4:
        for mu in parts4:
            for nu in parts4:
                total_triples += 1
                if check_weyl_horn_admissible(lam, mu, nu):
                    admissible_triples += 1
    kite_us = int((time.perf_counter() - t_kite_0) * 1_000_000)
    rejected_triples = total_triples - admissible_triples
    rejection_ratio = Fraction(rejected_triples, total_triples)
    wb.add_assertion(
        "weyl_horn_candidate_kite_prunes_over_95pct",
        computed="1" if (rejection_ratio > Fraction(95, 100) and admissible_triples > 0) else "0",
        expected="1",
        source="QOU.PreTranscription.FoldedWalkJetCutoff.fusion_zero_of_checkAdmissible_false",
    )

    wb.set_content_block("thm:folded-walk-jet-cutoff-and-interval-pruner")
    wb.set_description(
        "Compute Accelerator 4 (qou-ca4f): 85-dps validation & benchmark of the exact-int "
        "(perm_u64, m) folded-walk jet DP in Z[h_A]/(h_A^{N+1}), square-root-free Z[z, h_A] "
        "parabolic / meet-in-the-middle trace pairing, sound all-n Hoefsmit Cauchy interval "
        "enclosure [l_N, u_N] (including S_12 ^4He 3.8823 and S_18 ^6Li 1010.43 regressions "
        "refuting C_tr = 1), 85-dps cross-checks against _exact_trace_engine.py & "
        "_habiro_coefficient_extract.py, and Z-linear Weyl-chamber CandidateKite pre-filtering."
    )
    wb.add_parameter("working_dps", WORKING_DPS)
    wb.add_parameter("q_0", fmt(q0))
    wb.add_parameter("h_A", fmt(h0))
    wb.add_parameter("markov_z", fmt(z0))
    wb.add_parameter("damping_factor_1_minus_q_inv_sq", fmt(damping0))

    wb.add_data(
        "lean_theorem",
        "qou:QOU.PreTranscription.FoldedWalkJetCutoff.folded_walk_jet_cutoff_and_interval_pruner",
    )
    wb.add_data(
        "damping_and_refactor_residuals",
        {
            "damping_ratio_residual": fmt(damping_residual),
            "term_refactor_residual": fmt(refactor_residual),
        },
    )
    wb.add_data(
        "unit_trace_bound_refutation",
        {
            "S12_w0_length": 66,
            "S12_trivial_sector_w_12_q0_66": fmt(s12_triv_w0),
            "S12_full_tr_M_w0": fmt(s12_full_tr_w0),
            "S12_coxeter_cap_q0_66": fmt(s12_coxeter_bound),
            "S18_w0_length": 153,
            "S18_trivial_sector_w_18_q0_153": fmt(s18_triv_w0),
            "S18_coxeter_cap_q0_153": fmt(s18_coxeter_bound),
        },
    )
    wb.add_data("braid_benchmarks", braid_results)
    wb.add_data("habiro_atomic_crosschecks_85dps", habiro_crosscheck)
    wb.add_data(
        "weyl_horn_candidate_kite_prefilter",
        {
            "rank": "A_3 (4-row dominant partitions, box sum <= 8)",
            "partitions_count": len(parts4),
            "total_candidate_triples": total_triples,
            "admissible_triples": admissible_triples,
            "rejected_triples": rejected_triples,
            "rejection_fraction": f"{rejection_ratio.numerator}/{rejection_ratio.denominator}",
            "elapsed_us": kite_us,
        },
    )
    out_path = wb.save(
        extra={
            "reference_blocks": [
                "thm:folded-walk-jet-cutoff-and-interval-pruner",
                "rem:complements-folded-alcove-walks-weyl-chambers",
            ]
        }
    )
    built = json.loads(out_path.read_text(encoding="utf-8"))
    if not built.get("allPassed", False):
        failed = [a for a in built.get("assertions", []) if not a.get("passed")]
        raise RuntimeError(f"Witness assertions failed: {failed}")
    print(f"Wrote witness: {out_path} (allPassed={built['allPassed']}, assertions={len(built['assertions'])})")
    print(f"  q_0 (85 dps)          = {fmt(q0)}")
    print(f"  1 - q_0^-2            = {fmt(damping0)}  (< h_A = {fmt(h0)})")
    print(f"  S_12 w_(12)*q_0^66    = {fmt(s12_triv_w0)}  (full tr_M(T_w0) = {fmt(s12_full_tr_w0)})")
    print(f"  S_18 w_(18)*q_0^153   = {fmt(s18_triv_w0)}")
    print(
        f"  CandidateKite A_3     = pruned {rejected_triples}/{total_triples} "
        f"({rejected_triples * 100 // total_triples}%) in {kite_us} us"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
