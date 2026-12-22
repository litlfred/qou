#!/usr/bin/env python3
"""Hoefsmit seminormal matrices and braid characters in **mpmath**, not float64.

The canonical fast path — ``pyhecke.syt_prefix_cache.build_seminormal_matrices_cached``
plus ``mass_at_3A_proper.chi_lambda_of_word`` — is float64 **by construction**:
``BlockCache`` computes its block values with ``math.sqrt`` against a ``1e-15``
degeneracy threshold, and the character routine accumulates the word into a
``numpy`` matrix and returns ``float(np.trace(...))``. Handing those functions a
50-dps ``mpf`` for ``q`` does not make them exact; numpy coerces on contact.

That matters under AGENTS.md §"PROBES ARE NOT EXEMPT": a probe whose substrate
block serialises a 50-digit ``q0`` while its payload is float64 advertises a
precision it does not have. This module supplies the same construction carried
end to end in ``mpmath``, so a probe can either compute in it or measure what
the float64 path was costing.

The formulas are Hoefsmit's, identical to the cached builder:

    ρ  = content(cell of k+1) − content(cell of k)
    a  = h / (1 − q^{−2ρ}),   a' = h / (1 − q^{2ρ}),   b = sqrt(|a·a' + 1|)

with the diagonal case ``a`` when the (k, k+1) transposition fixes the tableau,
and the 2×2 block ``[[a, b], [b, a']]`` on the swap pair otherwise.

Cost: dimensions at λ ⊢ 6 reach 16, so a 23-crossing word is ~10⁶ mpf products
per partition — a few seconds at 50 dps. Do not reach for this at λ ⊢ 12.
"""
from __future__ import annotations

import mpmath as mp


class BlockCacheMP:
    """Memoized (a, a', b) by content distance ρ, in mpmath.

    Mirrors ``pyhecke.syt_prefix_cache.BlockCache`` exactly, with two
    differences that are the whole point: ``mp.sqrt`` in place of
    ``math.sqrt``, and a degeneracy threshold tied to the working precision
    rather than the fixed float64 ``1e-15``.
    """

    def __init__(self, q, h=None):
        self.q = mp.mpf(q)
        self.h = mp.mpf(h) if h is not None else self.q - 1 / self.q
        self.hits = 0
        self.misses = 0
        self._by_rho: dict[int, tuple] = {}
        # Degeneracy guard scaled to the working precision, not to float64.
        self._eps = mp.mpf(10) ** (-(mp.mp.dps - 5))

    def get(self, rho: int):
        cached = self._by_rho.get(rho)
        if cached is not None:
            self.hits += 1
            return cached
        self.misses += 1
        q, h = self.q, self.h
        denom_a = 1 - q ** (-2 * rho)
        a = h / denom_a if abs(denom_a) > self._eps else mp.mpf(0)
        denom_ap = 1 - q ** (2 * rho)
        a_prime = h / denom_ap if abs(denom_ap) > self._eps else mp.mpf(0)
        b = mp.sqrt(abs(a * a_prime + 1))
        entry = (a, a_prime, b)
        self._by_rho[rho] = entry
        return entry


def seminormal_matrices_mp(shape, *, cache: BlockCacheMP):
    """``(sigmas, dim, syts)`` with ``sigmas`` a list of ``mp.matrix``.

    Same signature and same SYT ordering as
    ``build_seminormal_matrices_cached``, so results are directly comparable
    element by element.
    """
    from hecke_characters import standard_young_tableaux

    syts, cells, contents = standard_young_tableaux(shape)
    dim = len(syts)
    if dim == 0:
        return [], dim, syts
    n = sum(shape)

    syt_keys = [tuple(sorted(T.items())) for T in syts]
    syt_to_idx = {k: i for i, k in enumerate(syt_keys)}

    sigmas = []
    for k in range(1, n):
        M = mp.zeros(dim, dim)
        processed = [False] * dim
        for i in range(dim):
            if processed[i]:
                continue
            ci_k = syts[i][k]
            ci_k1 = syts[i][k + 1]
            a, a_prime, b = cache.get(contents[ci_k1] - contents[ci_k])

            Ti = dict(syts[i])
            Ti[k] = ci_k1
            Ti[k + 1] = ci_k
            j = syt_to_idx.get(tuple(sorted(Ti.items())))

            if j is None or j == i:
                M[i, i] = a
                processed[i] = True
            else:
                M[i, i] = a
                M[j, j] = a_prime
                M[i, j] = b
                M[j, i] = b
                processed[i] = True
                processed[j] = True
        sigmas.append(M)
    return sigmas, dim, syts


def chi_lambda_of_word_mp(sigmas, dim, word, n_gens_required: int):
    """χ_λ(W) = tr Π_k (c_k·σ_{g_k} + d_k·I), as an ``mpf``.

    ``word`` is the list of ``(c, d, gen_idx)`` triples from
    ``atom_braid_word_3A``; its offsets are already exact mpf, so nothing here
    reintroduces a float. Accumulation order matches
    ``mass_at_3A_proper.chi_lambda_of_word`` (``product = product @ M``).
    """
    if dim == 0:
        return mp.mpf(0)
    product = mp.eye(dim)
    I = mp.eye(dim)
    for (c, d, g) in word:
        if g >= len(sigmas):
            raise IndexError(
                f"word uses generator σ_{g} but only {len(sigmas)} seminormal "
                f"matrices were provided (partition too small)")
        product = product * (mp.mpf(c) * sigmas[g] + mp.mpf(d) * I)
    return mp.fsum(product[i, i] for i in range(dim))


def _extract_coo_exact(M, dim: int) -> list[tuple[int, int, object]]:
    """Extract nonzero ``(row, col, val)`` triples without converting to float64.

    Accepts ``mp.matrix``, ``ExactSparseMatrix``, ``_ExactCOO``, ``scipy.sparse``
    matrices, ``numpy.ndarray`` (including ``dtype=object``), or nested
    ``tuple``/``list`` carriers.
    """
    if hasattr(M, "row") and hasattr(M, "col") and hasattr(M, "data"):
        return [(int(r), int(c), v)
                for r, c, v in zip(M.row, M.col, M.data) if v != 0]
    if hasattr(M, "tocoo"):
        coo = M.tocoo()
        return [(int(r), int(c), v)
                for r, c, v in zip(coo.row, coo.col, coo.data) if v != 0]
    # mpmath 1.3 stores the entries as `_matrix__data`, 1.4 as `_data`.
    data = getattr(M, "_matrix__data", None)
    if data is None and isinstance(M, mp.matrix):
        data = getattr(M, "_data", None)
    if isinstance(data, dict):
        return [(int(i), int(j), v) for (i, j), v in data.items() if v != 0]
    if hasattr(M, "shape") and hasattr(M, "dtype") and hasattr(M, "nonzero"):
        ii, jj = M.nonzero()
        return [(int(i), int(j), M[int(i), int(j)]) for i, j in zip(ii, jj)]
    entries = []
    for i in range(dim):
        row_i = M[i]
        for j in range(dim):
            v = row_i[j]
            if v != 0:
                entries.append((i, j, v))
    return entries


def _sparse_rows(M, dim):
    """Exact carrier -> list of ``[(col, value), ...]`` per row, zeros dropped."""
    rows = [[] for _ in range(dim)]
    for i, j, v in _extract_coo_exact(M, dim):
        rows[i].append((j, v))
    for row in rows:
        row.sort(key=lambda iv: iv[0])
    return rows


def decompose_hoefsmit_generator_exact(M, dim: int):
    """Decompose a Hoefsmit seminormal generator into 1x1 singletons and 2x2
    swap pairs in ``O(nnz + dim)``, returning ``(singletons, pairs)`` or
    ``None`` if ``M`` has more than one off-diagonal entry in any row/column.

    * ``singletons``: list of ``(i, a_i)`` for unmatched columns ``i``.
    * ``pairs``: list of ``(i, j, a_i, a_j, b_ij, b_ji)`` with ``i < j``,
      disjoint across ``0 .. dim-1``, where ``b_ij = M[i, j]`` and
      ``b_ji = M[j, i]``.

    Because every SYT swap ``(k, k+1)`` is an involution on standard tableaux,
    every Young–Hoefsmit generator satisfies this disjoint-matching structure
    identically.  Returning ``None`` on violation preserves exactness on
    arbitrary non-Hoefsmit sparse inputs via the general column fallback.
    """
    zero = mp.mpf(0)
    diag = [zero] * dim
    off_map: dict[tuple[int, int], object] = {}
    partner: list[int | None] = [None] * dim
    for r, c, v in _extract_coo_exact(M, dim):
        if r == c:
            diag[r] = diag[r] + mp.mpf(v)
        else:
            key = (r, c)
            off_map[key] = off_map.get(key, zero) + mp.mpf(v)
    for (r, c), v in list(off_map.items()):
        if v == 0:
            del off_map[(r, c)]
            continue
        p_r = partner[r]
        if p_r is not None and p_r != c:
            return None
        p_c = partner[c]
        if p_c is not None and p_c != r:
            return None
        partner[r] = c
        partner[c] = r
    singletons = []
    pairs = []
    seen = [False] * dim
    for i in range(dim):
        if seen[i]:
            continue
        j = partner[i]
        if j is None:
            singletons.append((i, diag[i]))
            seen[i] = True
        else:
            lo, hi = (i, j) if i < j else (j, i)
            pairs.append((
                lo, hi,
                diag[lo], diag[hi],
                off_map.get((lo, hi), zero),
                off_map.get((hi, lo), zero),
            ))
            seen[lo] = True
            seen[hi] = True
    return singletons, pairs


try:
    import flint as _flint
    _HAS_FLINT_ARB = hasattr(_flint, "arb_mat") and hasattr(_flint, "arb")
except ImportError:  # pragma: no cover
    _flint = None
    _HAS_FLINT_ARB = False


def _mpf_to_arb(x):
    """Lossless dyadic conversion ``mpmath.mpf`` / ``int`` -> ``flint.arb`` at
    the ambient ``flint.ctx.dps`` (zero float64 or decimal-string intermediate).
    """
    if isinstance(x, int):
        return _flint.arb(x)
    mx = x if hasattr(x, "_mpf_") else mp.mpf(x)
    sign, man, exp, _bc = mx._mpf_
    if man == 0:
        return _flint.arb(0)
    signed_man = -int(man) if sign else int(man)
    return _flint.arb(signed_man) * (_flint.arb(2) ** int(exp))


def _arb_to_mpf_checked(val, dps: int, tol_arb) -> mp.mpf | None:
    """Convert ``flint.arb`` ball to ``mp.mpf`` if its certified radius is
    strictly below ``tol_arb``; return ``None`` if higher guard precision is
    needed.
    """
    if not bool(val.rad() < tol_arb):
        return None
    with mp.workdps(dps + 15):
        mid = mp.mpf(val.str(dps + 10, radius=False))
    return +mid


def _prepare_flint_generators(sigmas, dim: int):
    """Pre-convert ``sigmas`` into ``flint.arb`` Hoefsmit decompositions (or
    general sparse column lists if a matrix is not a partial matching).
    """
    prepped = []
    for M in sigmas:
        dec = decompose_hoefsmit_generator_exact(M, dim)
        if dec is not None:
            singletons, pairs = dec
            s_arb = [(i, _mpf_to_arb(a_i)) for i, a_i in singletons]
            p_arb = [
                (i, j, _mpf_to_arb(a_i), _mpf_to_arb(a_j),
                 _mpf_to_arb(b_ij), _mpf_to_arb(b_ji))
                for (i, j, a_i, a_j, b_ij, b_ji) in pairs
            ]
            prepped.append(("hoefsmit", s_arb, p_arb))
        else:
            col_entries = [[] for _ in range(dim)]
            for r, c, v in _extract_coo_exact(M, dim):
                col_entries[c].append((r, _mpf_to_arb(v)))
            prepped.append(("general", col_entries, None))
    return prepped


def _step_columns_flint(cols, prepped_g, c_arb, d_arb, dim: int):
    """In-place right-multiplication ``M <- M @ (c * sigma_g + d * I)`` on a
    list ``cols`` of ``dim`` column ``arb_mat(dim, 1)`` vectors.
    """
    kind, part1, part2 = prepped_g
    if kind == "hoefsmit":
        for i, a_i in part1:
            cols[i] = cols[i] * (c_arb * a_i + d_arb)
        for i, j, a_i, a_j, b_ij, b_ji in part2:
            ci = cols[i]
            cj = cols[j]
            cols[i] = ci * (c_arb * a_i + d_arb) + cj * (c_arb * b_ji)
            cols[j] = ci * (c_arb * b_ij) + cj * (c_arb * a_j + d_arb)
    else:
        new_cols = [c * d_arb for c in cols]
        for j, entries_j in enumerate(part1):
            acc = new_cols[j]
            for r, v_rj in entries_j:
                acc = acc + cols[r] * (c_arb * v_rj)
            new_cols[j] = acc
        cols[:] = new_cols


def chi_lambda_of_word_sparse_mp_pure(sigmas, dim, word, n_gens_required: int):
    """Pure-``mpmath`` row-by-row sparse character ``chi_lambda(W)`` (zero
    ``flint`` dependency; kept as reference cross-check and bare-container
    fallback).
    """
    if dim == 0:
        return mp.mpf(0)
    for (_c, _d, g) in word:
        if g >= len(sigmas):
            raise IndexError(
                f"word uses generator sigma_{g} but only {len(sigmas)} "
                f"seminormal matrices were provided (partition too small)")
    sig_rows = [_sparse_rows(M, dim) for M in sigmas]
    coerced = [(mp.mpf(c), mp.mpf(d), g) for (c, d, g) in word]
    zero = mp.mpf(0)
    diagonal = []
    for start in range(dim):
        v = {start: mp.mpf(1)}
        for (c, d, g) in coerced:
            rows = sig_rows[g]
            nv = {}
            for i, vi in v.items():
                if d != 0:
                    nv[i] = nv.get(i, zero) + d * vi
                cvi = c * vi
                if cvi != 0:
                    for j, sv in rows[i]:
                        nv[j] = nv.get(j, zero) + cvi * sv
            v = {k: val for k, val in nv.items() if val != 0}
        diagonal.append(v.get(start, zero))
    return mp.fsum(diagonal)


def chi_lambda_of_word_sparse_mp(
    sigmas,
    dim,
    word,
    n_gens_required: int,
    *,
    dps: int | None = None,
    use_flint: bool = True,
):
    """Exact high-precision character ``chi_lambda(W) = tr prod_k (c_k sigma_{g_k} + d_k I)``
    in ``O(|word| * dim^2)`` using column-wise ``flint.arb_mat(dim, 1)`` ball
    arithmetic over Hoefsmit 1x1/2x2 blocks (bean ``qou-fmoi``).

    Zero ``float64`` enters at any stage: inputs are converted directly from
    ``mpf._mpf_`` dyadic rationals to ``flint.arb`` at ``dps + 35`` guard
    digits (retrying with doubled guard digits if the certified ball radius
    ever reaches ``10^{-(dps+5)}``), and falls back to
    ``chi_lambda_of_word_sparse_mp_pure`` if ``python-flint`` is unavailable.

    Accepts ``mp.matrix``, ``ExactSparseMatrix``, ``_ExactCOO``, or object
    ``ndarray``/tuple ``sigmas``.
    """
    if dim == 0:
        return mp.mpf(0)
    for (_c, _d, g) in word:
        if g >= len(sigmas):
            raise IndexError(
                f"word uses generator sigma_{g} but only {len(sigmas)} "
                f"seminormal matrices were provided (partition too small)")
    if not (use_flint and _HAS_FLINT_ARB):
        return chi_lambda_of_word_sparse_mp_pure(
            sigmas, dim, word, n_gens_required)

    target_dps = int(dps) if dps is not None else max(int(mp.mp.dps), 15)
    old_flint_dps = _flint.ctx.dps
    guard = max(target_dps + 35, 100)
    try:
        for _attempt in range(3):
            _flint.ctx.dps = guard
            tol_arb = _flint.arb(10) ** (-(target_dps + 5))
            prepped = _prepare_flint_generators(sigmas, dim)
            word_arb = [(_mpf_to_arb(c), _mpf_to_arb(d), int(g))
                        for (c, d, g) in word]
            cols = []
            for j in range(dim):
                col = _flint.arb_mat(dim, 1)
                col[j, 0] = 1
                cols.append(col)
            for c_arb, d_arb, g in word_arb:
                _step_columns_flint(cols, prepped[g], c_arb, d_arb, dim)
            tr_arb = _flint.arb(0)
            for j in range(dim):
                tr_arb = tr_arb + cols[j][j, 0]
            res = _arb_to_mpf_checked(tr_arb, target_dps, tol_arb)
            if res is not None:
                return res
            guard *= 2
    finally:
        _flint.ctx.dps = old_flint_dps
    return chi_lambda_of_word_sparse_mp_pure(sigmas, dim, word, n_gens_required)


def apply_hoefsmit_chain_steps_mp_pure(
    sigmas,
    dim: int,
    chains,
    *,
    dps: int | None = None,
) -> list[tuple[mp.mpf, mp.mpf]]:
    """Pure-``mpmath`` 1x1/2x2 sparse column accumulator for multi-step
    ``(trace, log_norm)`` trajectories (zero ``float64``, zero ``flint``).
    """
    target_dps = int(dps) if dps is not None else max(int(mp.mp.dps), 70)
    with mp.workdps(target_dps + 10):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        rescale_lim = mp.mpf(10) ** 80
        decs = [decompose_hoefsmit_generator_exact(S, dim) for S in sigmas]
        col_fallbacks = [
            None if dec is not None else _extract_coo_exact(S, dim)
            for S, dec in zip(sigmas, decs)
        ]
        cols = [[one if r == j else zero for r in range(dim)] for j in range(dim)]
        log_norm = zero
        out = []
        for chain in chains:
            for c_raw, d_raw, g in chain:
                c = mp.mpf(c_raw)
                d = mp.mpf(d_raw)
                dec = decs[g]
                if dec is not None:
                    singletons, pairs = dec
                    for i, a_i in singletons:
                        fac = c * a_i + d
                        col_i = cols[i]
                        cols[i] = [x * fac for x in col_i]
                    for i, j, a_i, a_j, b_ij, b_ji in pairs:
                        d_i = c * a_i + d
                        d_j = c * a_j + d
                        cb_ij = c * b_ij
                        cb_ji = c * b_ji
                        ci = cols[i]
                        cj = cols[j]
                        cols[i] = [ci[r] * d_i + cj[r] * cb_ji for r in range(dim)]
                        cols[j] = [ci[r] * cb_ij + cj[r] * d_j for r in range(dim)]
                else:
                    new_cols = [[x * d for x in col] for col in cols]
                    for r, col_idx, v in col_fallbacks[g]:
                        cv = c * mp.mpf(v)
                        src = cols[r]
                        dst = new_cols[col_idx]
                        for row_idx in range(dim):
                            dst[row_idx] += src[row_idx] * cv
                    cols = new_cols
            m_max = zero
            for col in cols:
                for x in col:
                    ax = abs(x)
                    if ax > m_max:
                        m_max = ax
            if m_max > rescale_lim:
                inv_m = one / m_max
                cols = [[x * inv_m for x in col] for col in cols]
                log_norm = log_norm + mp.log(m_max)
            tr_val = mp.fsum(cols[j][j] for j in range(dim))
            out.append((tr_val, log_norm))
    return [(+t, +ln) for (t, ln) in out]


def apply_hoefsmit_chain_steps_exact(
    sigmas,
    dim: int,
    chains,
    *,
    dps: int | None = None,
    use_flint: bool = True,
) -> list[tuple[mp.mpf, mp.mpf]]:
    """Exact high-precision sparse step-trace accumulator for ``hecke_core_legacy``
    (bean ``qou-sv7h``).

    Evaluates ``M <- M @ (c * sigma_gen + d * I)`` across each step's ``chain``
    in ``O(dim * nnz) = O(dim^2)`` C-level ``flint.arb_mat(dim, 1)`` column
    operations (with periodic ``max|M| > 10^80`` rescaling identical to the
    legacy recurrence and ``lp_accumulator_core.rs``), returning
    ``[(trace_step, log_norm_step), ...]`` as ``mpmath.mpf`` at ``dps``.
    """
    if dim == 0:
        return [(mp.mpf(0), mp.mpf(0)) for _ in chains]
    target_dps = int(dps) if dps is not None else max(int(mp.mp.dps), 70)
    if not (use_flint and _HAS_FLINT_ARB):
        return apply_hoefsmit_chain_steps_mp_pure(sigmas, dim, chains, dps=target_dps)

    old_flint_dps = _flint.ctx.dps
    guard = max(target_dps + 35, 105)
    try:
        for _attempt in range(3):
            _flint.ctx.dps = guard
            tol_arb = _flint.arb(10) ** (-(target_dps + 5))
            rescale_arb = _flint.arb(10) ** 80
            prepped = _prepare_flint_generators(sigmas, dim)
            chains_arb = [
                [(_mpf_to_arb(c), _mpf_to_arb(d), int(g)) for (c, d, g) in ch]
                for ch in chains
            ]
            cols = []
            for j in range(dim):
                col = _flint.arb_mat(dim, 1)
                col[j, 0] = 1
                cols.append(col)
            log_norm_arb = _flint.arb(0)
            step_balls = []
            ok = True
            for ch_arb in chains_arb:
                for c_arb, d_arb, g in ch_arb:
                    _step_columns_flint(cols, prepped[g], c_arb, d_arb, dim)
                # Check max|M[r, j]| for periodic 10^80 overflow rescale.
                m_max = _flint.arb(0)
                for j in range(dim):
                    col_j = cols[j]
                    for r in range(dim):
                        v_abs = abs(col_j[r, 0])
                        if bool(v_abs > m_max):
                            m_max = v_abs
                if bool(m_max > rescale_arb):
                    inv_max = _flint.arb(1) / m_max
                    cols = [col_j * inv_max for col_j in cols]
                    log_norm_arb = log_norm_arb + m_max.log()
                tr_arb = _flint.arb(0)
                for j in range(dim):
                    tr_arb = tr_arb + cols[j][j, 0]
                t_mp = _arb_to_mpf_checked(tr_arb, target_dps, tol_arb)
                ln_mp = _arb_to_mpf_checked(log_norm_arb, target_dps, tol_arb)
                if t_mp is None or ln_mp is None:
                    ok = False
                    break
                step_balls.append((t_mp, ln_mp))
            if ok:
                return step_balls
            guard *= 2
    finally:
        _flint.ctx.dps = old_flint_dps
    return apply_hoefsmit_chain_steps_mp_pure(sigmas, dim, chains, dps=target_dps)
