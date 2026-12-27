#!/usr/bin/env python3
"""Isospin term for 14C from the most-bound state of the ruled chain (preregistered).

Reads the per-edge pair-isospin channel logs w_0, w_1 of PR #10965
(edge-isospin-channels.witness.json, 60 dps) and asks what the variational reading
(H-var: the nucleus is the most-bound state at fixed T_z) of the additive edge operator
(H-add: B = E0 * sum_edges (w0 P0 + w1 P1)) gives on the ruled graph, the open chain of A sites.

    B = E0 * sum_edges [(w0 + 3 w1)/4 + (w1 - w0) t_a.t_b]

so the most-bound state maximises (w1 - w0) * <H0>, H0 = sum_{i} t_i.t_{i+1}.

Arithmetic: H0 is built as the exact integer matrix 4*H0 on each S_z sector. numpy/scipy
float64 is used ONLY to seed an eigenvector; every reported eigenvalue is a Ritz value of a
mpmath Lanczos run (full reorthogonalisation) with an mpmath residual bound
|lambda - lambda_true| <= ||H v - lambda v|| (symmetric H, unit v). Comparisons (kappa*) come
from AME via PR #10932 and are never inputs.
"""
from __future__ import annotations

import json
import os
import sys
from itertools import combinations

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as spla

set_compute_dps(50)
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
EDGE_WITNESS = os.path.join(REPO, "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json")


def sector_basis(A, k):
    """Bit strings of length A with k up spins (k = T_z + A/2)."""
    states = []
    for ups in combinations(range(A), k):
        s = 0
        for u in ups:
            s |= 1 << u
        states.append(s)
    return states, {s: i for i, s in enumerate(states)}


def chain_edges(A):
    return [(i, i + 1) for i in range(A - 1)]


def int_matrix_4H(A, k, edges):
    """Exact integer entries of 4 * sum_edges t_a.t_b on the sector: list of (row, col, int)."""
    states, index = sector_basis(A, k)
    entries = []
    for r, s in enumerate(states):
        diag = 0
        for a, b in edges:
            ba, bb = (s >> a) & 1, (s >> b) & 1
            if ba == bb:
                diag += 1
            else:
                diag -= 1
                t = s ^ ((1 << a) | (1 << b))
                entries.append((r, index[t], 2))
        entries.append((r, r, diag))
    return len(states), entries


def to_rows(n, entries):
    rows = [[] for _ in range(n)]
    for r, c, v in entries:
        rows[r].append((c, v))
    return rows


def matvec_mp(rows, v):
    return [mp.fsum(val * v[c] for c, val in row) for row in rows]


def dot(u, v):
    return mp.fsum(a * b for a, b in zip(u, v))


_B_BITS = 18
_B_BASE = 1 << _B_BITS
_B_MASK = _B_BASE - 1
_B_HALF = 1 << (_B_BITS - 1)
_K_FRAC = 10                   # 180 fractional bits (~54 decimal digits)
_L_LIMBS = 11                  # 198 total bits (18 integer bits, headroom up to +-2^17)
_FRAC_BITS = _B_BITS * _K_FRAC
_ANTI_IDX = [
    (np.array([a for a in range(max(0, k - _L_LIMBS + 1), min(_L_LIMBS, k + 1))]),
     np.array([k - a for a in range(max(0, k - _L_LIMBS + 1), min(_L_LIMBS, k + 1))]))
    for k in range(2 * _L_LIMBS - 1)
]


def _exact_int_matmul(A: np.ndarray, B: np.ndarray) -> np.ndarray:
    """Bit-exact integer matrix multiply via OpenBLAS DGEMM for bounded 18-bit limbs.

    Every entry of A and B satisfies |x| <= 2^17, so each inner product over k <= 65,536
    is bounded by 65,536 * 2^34 = 1.13e15 < 2^53 = 9.0e15 (zero rounding error in double).
    """
    return np.rint(A.astype(np.double, copy=False) @ B.astype(np.double, copy=False)).astype(np.int64)


def _exact_f64_matmul(A_f64: np.ndarray, B_f64: np.ndarray) -> np.ndarray:
    """Bit-exact integer matrix multiply from pre-cast float64 limb buffers."""
    return np.rint(A_f64 @ B_f64).astype(np.int64)


def _carry_norm_limbs(A: np.ndarray) -> np.ndarray:
    """Propagate carries on an (n, L) int64 array into balanced base-2^18 limbs in [-2^17, 2^17)."""
    out = np.empty_like(A)
    carry = np.zeros(A.shape[0], dtype=np.int64)
    L = A.shape[1]
    for k in range(L - 1):
        v = A[:, k] + carry
        r = v & _B_MASK
        r -= (r >= _B_HALF).astype(np.int64) << _B_BITS
        carry = (v - r) >> _B_BITS
        out[:, k] = r
    out[:, L - 1] = A[:, L - 1] + carry
    return out


def _int_to_limbs(x: int, L: int = _L_LIMBS) -> np.ndarray:
    out = np.zeros(L, dtype=np.int64)
    for k in range(L - 1):
        r = x & _B_MASK
        if r >= _B_HALF:
            r -= _B_BASE
        out[k] = r
        x = (x - r) >> _B_BITS
    out[L - 1] = x
    return out


def _seed_to_limbs(seed: np.ndarray) -> np.ndarray:
    """Vectorized conversion of float64 unit seed vector to balanced base-2^18 limbs."""
    n = len(seed)
    out = np.zeros((n, _L_LIMBS), dtype=np.int64)
    # Extract top 54 bits (3 x 18-bit limbs) directly from float64 seed
    rem = seed.astype(np.double, copy=True)
    for k in range(_K_FRAC, _K_FRAC - 4, -1):
        if k < 0:
            break
        q = np.rint(rem)
        out[:, k] = q.astype(np.int64)
        rem = (rem - q) * float(_B_BASE)
    return _carry_norm_limbs(out)


def _limbs_to_ints(A: np.ndarray) -> list[int]:
    n, L = A.shape
    res = [0] * n
    for k in range(L - 1, -1, -1):
        col = A[:, k].tolist()
        res = [(r << _B_BITS) + c for r, c in zip(res, col)]
    return res


def _reduce_prod_batch(M_all: np.ndarray) -> list[int]:
    """Vectorized reduction of an (m, L, L) int64 limb cross-product tensor to m exact Python ints."""
    m = M_all.shape[0]
    totals = [0] * m
    for k, (ia, ib) in enumerate(_ANTI_IDX):
        s_vec = M_all[:, ia, ib].sum(axis=1).tolist()
        sh = _B_BITS * k
        for i, s in enumerate(s_vec):
            if s:
                totals[i] += s << sh
    return totals


def _dot_limbs(U: np.ndarray, V: np.ndarray) -> int:
    """Exact inner product of two (n, L) int64 limb vectors (zero overflow for n <= 65,536)."""
    return _reduce_prod_batch(_exact_int_matmul(U.T, V)[None, :, :])[0]


def _mul_cmat(c_int: int, L: int = _L_LIMBS) -> np.ndarray:
    c_limbs = _int_to_limbs(c_int, L)
    C_mat = np.zeros((L, 2 * L), dtype=np.int64)
    for a in range(L):
        C_mat[a, a : a + L] = c_limbs
    return C_mat


def _mul_scalar_shift(Q: np.ndarray, c_int: int, shift_limbs: int = _K_FRAC) -> np.ndarray:
    """Exact (c_int * Q) >> (_B_BITS * shift_limbs) returned as normalized (n, L) int64 limbs."""
    L = Q.shape[1]
    P = _carry_norm_limbs(_exact_int_matmul(Q, _mul_cmat(c_int, L)))
    return P[:, shift_limbs : shift_limbs + L].copy()


def _normalize_limbs(V: np.ndarray) -> tuple[np.ndarray, int]:
    """Return (unit_V_limbs, norm_int) where unit_V = (V << _FRAC_BITS) // norm_int."""
    import math
    norm_sq = _dot_limbs(V, V)
    nrm = math.isqrt(norm_sq)
    if nrm == 0:
        return V.copy(), 0
    delta_limbs = (_FRAC_BITS - nrm.bit_length()) // _B_BITS
    if delta_limbs > 0:
        V_work = np.zeros_like(V)
        if delta_limbs < _L_LIMBS:
            V_work[:, delta_limbs:] = V[:, : _L_LIMBS - delta_limbs]
        nrm_work = nrm << (_B_BITS * delta_limbs)
    elif delta_limbs < 0:
        sh = -delta_limbs
        V_work = np.zeros_like(V)
        if sh < _L_LIMBS:
            V_work[:, : _L_LIMBS - sh] = V[:, sh:]
        nrm_work = nrm >> (_B_BITS * sh)
    else:
        V_work = V
        nrm_work = nrm
    inv_int = (1 << (2 * _FRAC_BITS)) // nrm_work
    return _mul_scalar_shift(V_work, inv_int, _K_FRAC), nrm


def lowest_eig_mp(n, entries, which, target_res=None, return_vec=True):
    """Extreme eigenvalue of 4H on the sector: float64 seed, exact int64-limb Lanczos + certified residual bound.

    which = 'SA' (smallest) or 'LA' (largest). Returns (lambda_of_H0, residual_bound_H0, vector).
    """
    with mp.workdps(max(55, mp.mp.dps)):
        res_goal = mp.mpf(10) ** -40 if target_res is None else mp.mpf(target_res)
        rows_i = [r for r, _, _ in entries]
        cols_i = [c for _, c, _ in entries]
        vals_i = [int(v) for _, _, v in entries]
        H_csr = sp.coo_matrix((np.array(vals_i, dtype=np.int64), (rows_i, cols_i)), shape=(n, n)).tocsr()
        # Check whether the uniform vector is an exact eigenvector for LA (e.g. ferromagnetic top state),
        # verified directly by exact integer row-sum invariance.
        if which == "LA":
            row_sums = np.asarray(H_csr.sum(axis=1)).ravel()
            if row_sums.min() == row_sums.max():
                lam_exact = mp.mpf(int(row_sums[0]))
                inv_sq = mp.mpf(1) / mp.sqrt(mp.mpf(n))
                v0 = [inv_sq] * n if return_vec else None
                return lam_exact / 4, mp.mpf(0), v0
        M_f64 = sp.coo_matrix(([float(v) for v in vals_i], (rows_i, cols_i)), shape=(n, n)).tocsr()
        if n <= 3:
            w, V = np.linalg.eigh(M_f64.toarray())
            seed = V[:, 0] if which == "SA" else V[:, -1]
        else:
            w, V = spla.eigsh(M_f64, k=1, which=which, tol=1e-14)
            seed = V[:, 0]
        # Exact base-2^18 int64-limb Lanczos (180 fractional bits ~ 54 decimal digits),
        # followed by exact integer Rayleigh quotient & certified residual bound ||H v - lambda v||.
        V_limbs = _seed_to_limbs(seed)
        for _ in range(10):
            lam, res, V_limbs = _lanczos_refine_limbs(H_csr, n, V_limbs, which)
            if res < res_goal:
                break
        if return_vec:
            inv_scale = mp.ldexp(mp.mpf(1), -_FRAC_BITS)
            v0 = [mp.mpf(x) * inv_scale for x in _limbs_to_ints(V_limbs)]
        else:
            v0 = None
        return lam / 4, res / 4, v0


def _tridiag_extreme_eigvec(alphas, betas, bits: int, which: str):
    """Extreme eigenvector of symmetric tridiagonal Tm via flint (fallback mp.eigsy)."""
    m = len(alphas)
    if m == 1:
        return [mp.mpf(1)]
    try:
        import flint as _flint
        dps = max(55, mp.mp.dps)
        guard_dps = dps + 25
        old_dps = _flint.ctx.dps
        try:
            _flint.ctx.dps = guard_dps
            Tm_f = _flint.acb_mat(m, m)
            for i in range(m):
                Tm_f[i, i] = _flint.acb(mp.nstr(alphas[i], guard_dps))
                if i + 1 < m:
                    b_val = _flint.acb(mp.nstr(mp.ldexp(mp.mpf(betas[i]), -bits), guard_dps))
                    Tm_f[i, i + 1] = b_val
                    Tm_f[i + 1, i] = b_val
            E_f, R_f = Tm_f.eig(right=True, algorithm="approx")
            evals_re = [mp.mpf(e.real.mid().str(dps + 10, radius=False)) for e in E_f]
            idx = min(range(m), key=lambda i: evals_re[i]) if which == "SA" else max(range(m), key=lambda i: evals_re[i])
            return [mp.mpf(R_f[i, idx].real.mid().str(dps + 10, radius=False)) for i in range(m)]
        finally:
            _flint.ctx.dps = old_dps
    except Exception:
        pass
    Tm = mp.matrix(m, m)
    for i in range(m):
        Tm[i, i] = alphas[i]
        if i + 1 < m:
            Tm[i, i + 1] = Tm[i + 1, i] = mp.ldexp(mp.mpf(betas[i]), -bits)
    E, U = mp.eigsy(Tm)
    idx = min(range(m), key=lambda i: E[i]) if which == "SA" else max(range(m), key=lambda i: E[i])
    return [U[i, idx] for i in range(m)]


def _lanczos_refine_limbs(H_csr, n, V_limbs, which):
    scale = 1 << _FRAC_BITS
    L = _L_LIMBS
    steps = min(n, 36)
    Q_buf = np.empty((n, steps * L), dtype=np.int64)
    Q_f64 = np.empty((n, steps * L), dtype=np.double)
    q0, _ = _normalize_limbs(V_limbs)
    Q_buf[:, :L] = q0
    Q_f64[:, :L] = q0
    alphas, betas = [], []
    tol_int = scale // (10 ** (mp.mp.dps - 5))
    reorth_tol = 1 << (_FRAC_BITS - 120)
    m_cur = 1
    for j in range(steps):
        qj = Q_buf[:, j * L : (j + 1) * L]
        qj_f64 = Q_f64[:, j * L : (j + 1) * L]
        w_ = _carry_norm_limbs(H_csr @ qj)
        w_f64 = w_.astype(np.double)
        a_int = _reduce_prod_batch(_exact_f64_matmul(qj_f64.T, w_f64)[None, :, :])[0] >> _FRAC_BITS
        alphas.append(mp.ldexp(mp.mpf(a_int), -_FRAC_BITS))
        P_sub = _exact_f64_matmul(qj_f64, _mul_cmat(a_int, L).astype(np.double))
        if j > 0:
            P_sub += _exact_f64_matmul(Q_f64[:, (j - 1) * L : j * L], _mul_cmat(betas[-1], L).astype(np.double))
        P_sub = _carry_norm_limbs(P_sub)
        w_ = _carry_norm_limbs(w_ - P_sub[:, _K_FRAC : _K_FRAC + L])
        # Selective batched CGS2 (DGKS criterion) using cached float64 limb buffer
        Q_active_f64 = Q_f64[:, : m_cur * L]
        for _pass in range(2):
            w_f64 = w_.astype(np.double)
            M_all = _exact_f64_matmul(Q_active_f64.T, w_f64).reshape(m_cur, L, L)
            c_ints = [val >> _FRAC_BITS for val in _reduce_prod_batch(M_all)]
            max_c = max((abs(c) for c in c_ints), default=0)
            if max_c == 0:
                break
            C_all = np.zeros((m_cur * L, 2 * L), dtype=np.double)
            for k, c_int in enumerate(c_ints):
                if c_int:
                    C_all[k * L : (k + 1) * L] = _mul_cmat(c_int, L)
            P_reorth = _carry_norm_limbs(_exact_f64_matmul(Q_active_f64, C_all))
            w_ = _carry_norm_limbs(w_ - P_reorth[:, _K_FRAC : _K_FRAC + L])
            if max_c < reorth_tol:
                break
        q_next, b_int = _normalize_limbs(w_)
        if j == steps - 1 or b_int < tol_int:
            break
        betas.append(b_int)
        Q_buf[:, m_cur * L : (m_cur + 1) * L] = q_next
        Q_f64[:, m_cur * L : (m_cur + 1) * L] = q_next
        m_cur += 1
    m = len(alphas)
    u_vec = _tridiag_extreme_eigvec(alphas, betas, _FRAC_BITS, which)
    C_vec = np.zeros((m * L, 2 * L), dtype=np.double)
    for i in range(m):
        u_int = int(mp.nint(u_vec[i] * scale))
        if u_int:
            C_vec[i * L : (i + 1) * L] = _mul_cmat(u_int, L)
    P_vec = _carry_norm_limbs(_exact_f64_matmul(Q_f64[:, : m * L], C_vec))
    vec_limbs, _ = _normalize_limbs(P_vec[:, _K_FRAC : _K_FRAC + L].copy())
    # Exact Rayleigh quotient and certified residual bound from exact int64 CSR matvec
    hv_limbs = _carry_norm_limbs(H_csr @ vec_limbs)
    v_norm_sq = _dot_limbs(vec_limbs, vec_limbs)
    v_hv = _dot_limbs(vec_limbs, hv_limbs)
    lam = mp.mpf(v_hv) / mp.mpf(v_norm_sq)
    lam_int = int(mp.nint(lam * scale))
    diff_limbs = _carry_norm_limbs(hv_limbs - _mul_scalar_shift(vec_limbs, lam_int))
    res_sq = _dot_limbs(diff_limbs, diff_limbs)
    res = mp.sqrt(mp.mpf(res_sq)) / mp.sqrt(mp.mpf(v_norm_sq))
    return lam, res, vec_limbs


def _lanczos_refine(rows, n, v0, which):
    nrm = mp.sqrt(dot(v0, v0))
    Q = [[x / nrm for x in v0]]
    alphas, betas = [], []
    steps = min(n, 14)
    for j in range(steps):
        w_ = matvec_mp(rows, Q[j])
        a = dot(Q[j], w_)
        alphas.append(a)
        w_ = [wi - a * qi for wi, qi in zip(w_, Q[j])]
        if j > 0:
            w_ = [wi - betas[-1] * qi for wi, qi in zip(w_, Q[j - 1])]
        for qk in Q:  # full reorthogonalisation (twice)
            c = dot(qk, w_)
            w_ = [wi - c * qi for wi, qi in zip(w_, qk)]
        for qk in Q:
            c = dot(qk, w_)
            w_ = [wi - c * qi for wi, qi in zip(w_, qk)]
        b = mp.sqrt(dot(w_, w_))
        if j == steps - 1 or b < mp.mpf(10) ** (-(mp.mp.dps - 5)):
            break
        betas.append(b)
        Q.append([x / b for x in w_])
    m = len(alphas)
    Tm = mp.matrix(m, m)
    for i in range(m):
        Tm[i, i] = alphas[i]
        if i + 1 < m:
            Tm[i, i + 1] = Tm[i + 1, i] = betas[i]
    E, U = mp.eigsy(Tm)
    idx = min(range(m), key=lambda i: E[i]) if which == "SA" else max(range(m), key=lambda i: E[i])
    lam = E[idx]
    vec = [mp.fsum(U[i, idx] * Q[i][r] for i in range(m)) for r in range(n)]
    vn = mp.sqrt(dot(vec, vec))
    vec = [x / vn for x in vec]
    Hv = matvec_mp(rows, vec)
    res = mp.sqrt(mp.fsum((h - lam * x) ** 2 for h, x in zip(Hv, vec)))
    return lam, res, vec


def total_T_of(A, k, vec):
    """<S^2> on the vector via exact identity S^2 = S_z(S_z + 1) + S_- S_+; returns T solving T(T+1) = <S^2>."""
    sz = mp.mpf(k) - mp.mpf(A) / 2
    if k == A:
        sp_norm_sq = mp.mpf(0)
    else:
        scale = 1 << _FRAC_BITS
        v_ints = [int(mp.nint(x * scale)) for x in vec]
        v_norm_sq = sum(v * v for v in v_ints)
        states, _ = sector_basis(A, k)
        acc: dict[int, int] = {}
        full_mask = (1 << A) - 1
        for s, val in zip(states, v_ints):
            if not val:
                continue
            zeros = (~s) & full_mask
            while zeros:
                bit = zeros & -zeros
                zeros ^= bit
                t = s | bit
                acc[t] = acc.get(t, 0) + val
        sp_sq = sum(v * v for v in acc.values())
        sp_norm_sq = mp.mpf(sp_sq) / mp.mpf(v_norm_sq)
    s2 = sz * (sz + 1) + sp_norm_sq
    return (-1 + mp.sqrt(1 + 4 * s2)) / 2


def chain_spectrum(A):
    """lambda_min(T) and lambda_max(T) of H0 on the open chain, T = |T_z| sectors."""
    edges = chain_edges(A)
    out = {}
    half = mp.mpf(A) / 2
    for k in range(A // 2, -1, -1) if A % 2 == 0 else range((A + 1) // 2, -1, -1):
        Tz = half - k if k <= A / 2 else k - half
        Tz = abs(mp.mpf(k) - half)
        n, entries = int_matrix_4H(A, k, edges)
        lmin, rmin, vmin = lowest_eig_mp(n, entries, "SA")
        lmax, rmax, vmax = lowest_eig_mp(n, entries, "LA")
        out[str(Tz)] = {
            "dim": n,
            "lambda_min": lmin, "res_min": rmin, "T_of_min": total_T_of(A, k, vmin),
            "lambda_max": lmax, "res_max": rmax, "T_of_max": total_T_of(A, k, vmax),
        }
    return out


def s(x, k=20):
    return mp.nstr(x, k)


def main() -> int:
    with mp.workdps(max(50, mp.mp.dps)):
        return _run_main()


def _run_main() -> int:
    W = json.load(open(EDGE_WITNESS))
    E0 = {name: mp.mpf(v) for name, v in W["E0_MeV"].items()}
    kappa_star = mp.mpf(W["comparison_only"]["kappa_star_MeV"])
    letters = {name: (mp.mpf(row["w_0"]), mp.mpf(row["w_1"])) for name, row in W["edge"].items()}
    checks = {}

    print("open chain A = 14, H0 = sum t_i.t_{i+1}; lambda = extreme eigenvalue on each T_z sector")
    spec14 = chain_spectrum(14)
    for Tz, r in spec14.items():
        print(f"  T_z={Tz:>4s} dim={r['dim']:5d}  lambda_min={s(r['lambda_min'])} (res {s(r['res_min'],3)}, "
              f"T={s(r['T_of_min'],12)})  lambda_max={s(r['lambda_max'])} (T={s(r['T_of_max'],12)})")

    tol = mp.mpf(10) ** -30
    # Lieb-Mattis: the lowest state of sector T_z has T = |T_z| and lambda_min(T) increases with T.
    Tz_keys = sorted(spec14, key=lambda t: mp.mpf(t))
    lm = [spec14[t]["lambda_min"] for t in Tz_keys]
    checks["X2a: lowest state of each T_z sector has T = |T_z| (S^2 on the mpmath vector)"] = all(
        abs(spec14[t]["T_of_min"] - mp.mpf(t)) < mp.mpf(10) ** -20 for t in Tz_keys)
    checks["X2b: lambda_min(T) strictly increasing in T (Lieb-Mattis ordering)"] = all(
        lm[i] < lm[i + 1] for i in range(len(lm) - 1))
    checks["residuals of every lambda_min below 1e-30 (Ritz values certified)"] = all(
        spec14[t]["res_min"] < tol for t in Tz_keys)
    # lambda_max = (A-1)/4 is exact: each t.t <= 1/4 with equality on the T = A/2 multiplet;
    # the numerical value is only a cross-check, so a looser 1e-20 tolerance is used below.
    # X1: maximum of H0 in every sector is the ferromagnetic value (A-1)/4 with T = A/2.
    checks["X1: lambda_max = 13/4 with T = 7 in every T_z sector"] = all(
        abs(spec14[t]["lambda_max"] - mp.mpf(13) / 4) < mp.mpf(10) ** -20 and abs(spec14[t]["T_of_max"] - 7) < mp.mpf(10) ** -20
        for t in Tz_keys)

    gap = spec14["1.0"]["lambda_min"] - spec14["0.0"]["lambda_min"]
    print(f"\nchain gap lambda_min(T=1) - lambda_min(T=0) = {s(gap)}  (complete graph: 1)")
    print("rotor check (lambda_min(T) - lambda_min(0)) / (T(T+1)/2): 1 on the complete graph")
    rotor = {}
    for t in Tz_keys[1:]:
        T = mp.mpf(t)
        rotor[t] = (spec14[t]["lambda_min"] - spec14["0.0"]["lambda_min"]) / (T * (T + 1) / 2)
        print(f"  T={t:>4s}  {s(rotor[t],12)}")
    checks["X3: chain tower is not an exact T(T+1) rotor (ratio varies by > 1e-3)"] = (
        max(rotor.values()) - min(rotor.values()) > mp.mpf("1e-3"))

    # Isobar term under (H-add, H-var), per letter.
    print("\n14C (T_z=1) vs 14N (T_z=0) under H-add + H-var; strong dB = B(14N) - B(14C)")
    per_letter = {}
    for name, (w0, w1) in letters.items():
        if w1 > w0:  # most bound = max H0 = ferromagnet, T = 7 in both sectors
            T14C, T14N = 7, 7
            dH = spec14["1.0"]["lambda_max"] - spec14["0.0"]["lambda_max"]
            dB_ruled = E0["ruled_2026_09_05"] * (w1 - w0) * (-dH)
            dB_ord0 = E0["order_zero"] * (w1 - w0) * (-dH)
        else:  # most bound = min H0, T = |T_z|
            T14C, T14N = 1, 0
            dB_ruled = E0["ruled_2026_09_05"] * (w0 - w1) * gap
            dB_ord0 = E0["order_zero"] * (w0 - w1) * gap
        kap = dB_ruled / 2
        per_letter[name] = {
            "w1_gt_w0": bool(w1 > w0), "T_14C": T14C, "T_14N": T14N,
            "dB_strong_14N_minus_14C_MeV_E0_ruled": s(dB_ruled, 30),
            "dB_strong_14N_minus_14C_MeV_E0_order0": s(dB_ord0, 30),
            "kappa_eff_MeV_E0_ruled": s(kap, 30),
            "kappa_eff_over_kappa_star_comparison": s(kap / kappa_star, 12),
            "complete_graph_kappa_MeV_E0_ruled": W["complete_graph_kappa"][name]["kappa_E0_ruled_MeV"],
        }
        print(f"  {name:20s} T(14C)={T14C} T(14N)={T14N}  dB={s(dB_ruled,12)} MeV  "
              f"kappa_eff={s(kap,12)} [/kappa* = {s(kap / kappa_star, 5)}]")
    ruled = per_letter["V(2)^3 [ruled B]"]
    checks["X1: ruled V(2)^3 gives T = 7 for 14C and 14N and strong dB = 0"] = (
        ruled["T_14C"] == 7 and ruled["T_14N"] == 7
        and abs(mp.mpf(ruled["dB_strong_14N_minus_14C_MeV_E0_ruled"])) < mp.mpf(10) ** -20)

    # X4 control: A = 3 chain, mirror pair T_z = +-1/2.
    spec3 = chain_spectrum(3)
    print("\nA = 3 chain control:", {t: (s(r["lambda_min"], 12), s(r["T_of_min"], 6)) for t, r in spec3.items()})
    checks["X4: A=3 lowest state of T_z=1/2 has T=1/2 (mirror pair share it; strong dB = 0)"] = (
        abs(spec3["0.5"]["T_of_min"] - mp.mpf("0.5")) < mp.mpf(10) ** -20)

    print("\nchecks:")
    for k, v in checks.items():
        print(f"  {'PASS' if v else 'FAIL'}  {k}")
    witness = {
        "probe": "isobar_ground_state_chain_probe",
        "q0Anchor": W["q0Anchor"], "q0": W["q0"],
        "hypotheses": {"H-add": "B = E0 sum_edges (w0 P0 + w1 P1) as an operator",
                       "H-var": "nucleus = most-bound state at fixed T_z"},
        "graph": "open chain A=14 (ruled atom word, A-1 bonds)",
        "chain_spectrum_A14": {t: {"dim": r["dim"], "lambda_min": s(r["lambda_min"], 40),
                                   "residual_min": s(r["res_min"], 3), "T_of_min": s(r["T_of_min"], 20),
                                   "lambda_max": s(r["lambda_max"], 40), "T_of_max": s(r["T_of_max"], 20)}
                               for t, r in spec14.items()},
        "chain_gap_T1_minus_T0": s(gap, 40),
        "rotor_ratio": {t: s(v, 20) for t, v in rotor.items()},
        "per_letter": per_letter,
        "checks": checks,
        "comparison_only": {"kappa_star_MeV": W["comparison_only"]["kappa_star_MeV"], "source": "PR #10932"},
        "fitted_parameters": 0,
        "inputs": {"edge_witness": "computations/probes/edge_isospin_channels/edge-isospin-channels.witness.json"},
    }
    atomic_write_json(os.path.join(HERE, "isobar-ground-state-chain.witness.json"), witness)
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
