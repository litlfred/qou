#!/usr/bin/env python3
"""
Shared-prefix cache for Hoefsmit seminormal matrix construction.

The Hoefsmit 1×1/2×2 block for generator σ_k in irrep λ acting on
the SYT |T⟩ depends only on the content distance
  ρ = c_T(k+1) − c_T(k)
between the cells of entries k and k+1.  This is identical for any
SYT of any partition sharing the same entry-k / entry-(k+1) cells.

``BlockCache`` keys by the rational ρ (an int in practice) and
stores the tuple (a_ρ, a'_ρ, b_ρ) used to build the block:

  a_ρ  = h / (1 − q^{−2ρ})         diagonal
  a'_ρ = h / (1 − q^{2ρ})          swap-diagonal (= a_{−ρ})
  b_ρ  = sqrt(a_ρ · a'_ρ + 1)      off-diagonal

Shared across the 77 partitions at n=12, block-value arithmetic is
evaluated at most (2n−1) times per q instead of
O(Σ_λ d_λ · (n−1)).  The bigger win is the SYT→index dict built
once per shape: it eliminates the O(d_λ²) inner search in the
legacy build_seminormal_matrices loop, which at n=12 dominates the
per-shape cost for large-dim irreps like (6, 3, 2, 1) where
d_λ ≫ 100.
"""
from __future__ import annotations

import math


def _sqrt_for(x):
    """Square root in x's OWN arithmetic — never narrower.

    `math.sqrt` returns a Python float whatever it is given. That silently
    truncated the off-diagonal `b` on the mpf path: with `q = mpf(Q_50_DIGIT_STR)`
    the diagonal entries `a`, `a'` carried 50 digits while `b` came back a float
    with relative error 1.36e-17 against `mp.sqrt(a*a' + 1)`. The seminormal
    matrices were therefore mixed-precision — 50-digit diagonal, 17-digit
    off-diagonal — which is exactly the shape the NO-FLOAT64 directive forbids,
    and it survived the earlier dtype fix in this file because that fix
    addressed the numpy ALLOCATION and not the value being stored.

    Dispatches on the operand rather than on a flag, matching `_value_dtype`
    below: an f64 `q` still takes the `math.sqrt` branch and is bit-identical.
    """
    # sympy first: an Expr is not a numbers.Real, and sympy.sqrt keeps the
    # radical exact rather than evaluating it.
    if type(x).__module__.startswith("sympy"):
        import sympy
        return sympy.sqrt(x)
    if type(x).__module__.startswith("mpmath"):
        import mpmath
        return mpmath.sqrt(x)
    return math.sqrt(x)


def _is_symbolic(x) -> bool:
    """True for a sympy expression — no float comparison is meaningful on one."""
    return type(x).__module__.startswith("sympy")


class BlockCache:
    """Cache of Hoefsmit block values keyed by content distance ρ.

    Shared across all ``build_seminormal_matrices_cached`` calls
    within a single Ocneanu inversion; tied to one q value.
    """

    def __init__(self, q: float, h: float):
        self.q = q
        self.h = h
        self.hits = 0
        self.misses = 0
        self._by_rho: dict[int, tuple[float, float, float]] = {}

    def get(self, rho: int) -> tuple[float, float, float]:
        """Return (a_ρ, a'_ρ, b_ρ) — computes and memoizes if unseen."""
        cached = self._by_rho.get(rho)
        if cached is not None:
            self.hits += 1
            return cached
        self.misses += 1
        q = self.q
        h = self.h
        symbolic = _is_symbolic(q)

        # The `abs(denom) > 1e-15` guard is a NUMERIC degeneracy test and is
        # meaningless on a sympy expression (`abs(1 - q**-2) > 1e-15` is an
        # unevaluated Relational, and `bool()` of it raises). Symbolically the
        # denominator vanishes only at rho == 0, which cannot occur: rho is the
        # content distance between the cells holding k and k+1, and two distinct
        # cells of an SYT never share a content along this pairing. So the
        # symbolic branch divides unguarded and stays exact.
        denom_a = 1 - q ** (-2 * rho)
        denom_ap = 1 - q ** (2 * rho)
        if symbolic:
            a = h / denom_a
            a_prime = h / denom_ap
            b = _sqrt_for(a * a_prime + 1)
        elif type(q).__module__.startswith("mpmath"):
            import mpmath
            eps = mpmath.mpf(10) ** (-(max(15, int(mpmath.mp.dps) - 5)))
            zero = mpmath.mpf(0)
            a = h / denom_a if abs(denom_a) > eps else zero
            a_prime = h / denom_ap if abs(denom_ap) > eps else zero
            b_sq = a * a_prime + 1
            b = _sqrt_for(abs(b_sq))
        else:
            a = h / denom_a if abs(denom_a) > 1e-15 else 0.0
            a_prime = h / denom_ap if abs(denom_ap) > 1e-15 else 0.0
            b_sq = a * a_prime + 1
            # `abs()` before the root is defensive, not cosmetic: b_sq is 0 at
            # |rho| = 1 and positive beyond, so a negative value here means a
            # degenerate q, and rounding can put it a hair below zero.
            b = _sqrt_for(abs(b_sq))
        entry = (a, a_prime, b)
        self._by_rho[rho] = entry
        return entry


class ExactSparseMatrix:
    """Exact sparse COO carrier for Hoefsmit seminormal matrices over
    non-float64 scalars (``mpmath.mpf``, ``sympy.Expr``, ``Fraction``).

    ``scipy.sparse`` containers only support machine numeric dtypes and raise
    ``ValueError: scipy.sparse does not support dtype object`` whenever
    ``BlockCache`` holds ``mpf`` entries at ``dim > 500`` (e.g. ``A = 4``,
    12 strands, bean ``qou-fmoi``).  ``scipy.sparse.issparse`` is deliberately
    ``False`` on this carrier so callers never route exact ``mpf`` entries into
    float64 sparse BLAS.
    """

    __slots__ = ("row", "col", "data", "shape", "_is_exact_sparse")

    def __init__(self, vals, rows, cols, shape):
        self.row = tuple(int(r) for r in rows)
        self.col = tuple(int(c) for c in cols)
        self.data = tuple(vals)
        self.shape = (int(shape[0]), int(shape[1]))
        self._is_exact_sparse = True

    @property
    def nnz(self) -> int:
        return len(self.data)

    def tocoo(self):
        return self

    def diagonal(self):
        import numpy as np
        dim = min(self.shape)
        zero = self.data[0] * 0 if self.data else 0
        diag = np.empty(dim, dtype=object)
        diag.fill(zero)
        for r, c, v in zip(self.row, self.col, self.data):
            if r == c:
                diag[r] = v
        return diag

    def trace(self):
        if not self.data:
            return 0
        diag_vals = [v for r, c, v in zip(self.row, self.col, self.data) if r == c]
        if diag_vals and type(diag_vals[0]).__module__.startswith("mpmath"):
            import mpmath
            return mpmath.fsum(diag_vals)
        return sum(diag_vals, self.data[0] * 0)

    def toarray(self):
        import numpy as np
        out = np.zeros(self.shape, dtype=object)
        for r, c, v in zip(self.row, self.col, self.data):
            out[r, c] = v
        return out


def _value_dtype(vals):
    """float64 if every entry is a plain float/int, else object.

    The seminormal entries inherit their type from `q`: an f64 `q` yields
    Python floats and a `dtype=object` array would only cost speed for no
    precision, while an mpf `q` yields mpf entries that a float64 array
    silently truncates to 53 bits. Deciding from the values rather than from a
    flag keeps both callers correct without a new argument.
    """
    import numbers
    for v in vals:
        if not isinstance(v, (float, int, numbers.Integral)):
            return object
        if isinstance(v, numbers.Real) and type(v) not in (float, int, bool):
            return object
    return float


def build_seminormal_matrices_cached(shape, *, cache: BlockCache,
                                        sparse=None,
                                        q_val: float = None):
    """Fast rebuild of Hoefsmit seminormal matrices using a shared
    BlockCache for content-distance arithmetic and a per-shape
    SYT→index map to eliminate the O(d_λ²) swap-partner search.

    Accepts an optional q_val override (Track 2 uses this to rebuild
    matrices at q^{-1} without rebuilding the cache).  If q_val is
    provided and differs from cache.q, a TRANSIENT BlockCache at the
    new q is used instead (the shared cache is unchanged).

    Returns (sigmas, dim, syts) matching
    hecke_characters.build_seminormal_matrices.
    """
    import numpy as np
    from hecke_characters import standard_young_tableaux

    syts, cells, contents = standard_young_tableaux(shape)
    dim = len(syts)
    if dim == 0:
        return [], dim, syts
    n = sum(shape)
    use_sparse = sparse if sparse is not None else (dim > 500)

    # Use a transient cache if q is overridden.
    if q_val is not None and q_val != cache.q:
        local_cache = BlockCache(q_val, q_val - 1 / q_val)
    else:
        local_cache = cache

    # Precompute SYT hashable→index map for O(1) swap-partner lookup.
    syt_keys = [tuple(sorted(T.items())) for T in syts]
    syt_to_idx = {k: i for i, k in enumerate(syt_keys)}

    sigmas = []
    for k in range(1, n):
        rows, cols, vals = [], [], []
        processed = [False] * dim
        for i in range(dim):
            if processed[i]:
                continue
            ci_k = syts[i][k]
            ci_k1 = syts[i][k + 1]
            rho = contents[ci_k1] - contents[ci_k]
            a, a_prime, b = local_cache.get(rho)

            # Swap entries k and k+1 and look up by dict.
            Ti = dict(syts[i])
            Ti[k] = ci_k1
            Ti[k + 1] = ci_k
            key = tuple(sorted(Ti.items()))
            j = syt_to_idx.get(key)

            if j is None or j == i:
                rows.append(i)
                cols.append(i)
                vals.append(a)
                processed[i] = True
            else:
                rows.extend([i, j, i, j])
                cols.extend([i, j, j, i])
                vals.extend([a, a_prime, b, b])
                processed[i] = True
                processed[j] = True

        val_dtype = _value_dtype(vals)
        if use_sparse:
            if val_dtype is object:
                M = ExactSparseMatrix(vals, rows, cols, shape=(dim, dim))
            else:
                from scipy import sparse as sp_sparse
                M = sp_sparse.csr_matrix(
                    (vals, (rows, cols)), shape=(dim, dim))
        else:
            # `np.zeros((dim, dim))` is float64, and `M[r, c] = v` with an mpf
            # `v` DOWNCASTS IT SILENTLY. That made the seminormal matrices f64
            # no matter what `q_val` was handed in: callers passing
            # `q_parameter.Q_MP` got the same 53-bit rep as callers passing the
            # f64 `Q`, and the extra digits were destroyed at this assignment.
            #
            # Downstream the damage compounds. `mass_at_3A_proper` multiplies
            # these against an mpf braid word (`c * sigmas[i] + d * I`), which
            # promotes the RESULT to dtype=object — so the computation pays
            # full mpmath cost (measured 642x at dim=162, bean qou-5qwb's
            # failure mode) while carrying only float64 information. Worst of
            # both: laundered precision AND the slow path.
            #
            # Fixed at the allocation, not by casting the braid word down —
            # that would be the direction the NO-FLOAT64 directive forbids.
            # An f64 `q` still allocates float64 and still hits BLAS, so
            # existing f64 callers are bit-identical and no slower.
            M = np.zeros((dim, dim), dtype=val_dtype)
            for r, c, v in zip(rows, cols, vals):
                M[r, c] = v
        sigmas.append(M)

    return sigmas, dim, syts
