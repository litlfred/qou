#!/usr/bin/env python3
"""Generic Jones-Markov atlas for H_n(q) — infrastructure for all atoms.

Per author direction 2026-05-25: "put in all infra for all nucleotides" +
"can we use inverse gram basis and crystal basis and partition
embeddings/repn?"

## Module purpose

Provides `solve_jones_markov_h_n(n, q)` — generic Jones-Markov weight
solver for arbitrary H_n(q) Hecke algebra. Returns per-partition y_λ
weights satisfying the Markov axiom.

## Method

Current (2026-12-15, issue #14781): y_λ is Wenzl's closed form
(`markov/markov_weights_symbolic.y_lambda_symbolic`) evaluated at q0 in
mpmath, and χ_λ comes from the MPFR Hoefsmit kernel. The cycle-type
linear system described below is how the module first worked; under
convention D it is rank-deficient for n ≥ 4 (y_λ = 0 for ℓ(λ) > 2), and
it was solved in float64.

Original method. For n with p(n) partitions:
  - p(n) partitions of n ↔ p(n) conjugacy classes of S_n ↔ p(n) cycle types
  - For each cycle type λ = (c_1, ..., c_r), build representative braid
    word: cycle (c_i) ↦ σ_a σ_{a+1} ... σ_{a+c_i-2}, concatenated with
    fresh strand offset per cycle
  - Markov axiom: tr_M(rep braid for cycle type λ) = z^{n - r(λ)}
    where r(λ) = number of parts, z = 1/(√q + 1/√q)
  - Build p(n)×p(n) q-Hecke character matrix A: A[i,j] = χ_{λ_j}(rep_i)
    via pyhecke_native.chi_lambda_braid (just-wired tier-3 infra)
  - Solve A · y = b where b[i] = z^{n - r(λ_i)} → y is Jones-Markov

The character matrix A is the q-deformed S_n character table —
invertible by Schur orthogonality at generic q (and at q = q_0 well-
conditioned per `alpha_k_jones_markov_h{3,4}.py` precedents).

## Feasibility per atom

| Atom | A | n = 3A | partitions | matrix entries | est. time |
|------|---|--------|------------|-----------------|-----------|
| 2H   | 2 | 6      | 11         | 121             | < 1 s     |
| 3H,3He | 3 | 9    | 30         | 900             | ~ 2 s     |
| 4He  | 4 | 12     | 77         | 5929            | ~ 10 s    |
| 5Li  | 5 | 15     | 176        | 30976           | ~ 40 s    |
| 6Li  | 6 | 18     | 385        | 148225          | ~ 4 min   |
| 7Li  | 7 | 21     | 792        | 627264          | ~ 15 min  |
| 8Be  | 8 | 24     | 1575       | 2.5M            | ~ 40 min  |

For A > 8 (12C onwards) — partition count blows up; need closed-form
q-Schur principal specialization (not implemented in this module).
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — bridge: reads a witness that co-moved into a cluster subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
from _precision import set_compute_dps  # noqa: E402 — raise dps before any mpmath value
import json
import sys
import time
from pathlib import Path

import mpmath as mp
import pyhecke_native as pn
from sympy.utilities.iterables import partitions
import sympy as sp
from math import factorial

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

# This producer never raised working precision, so every mpmath value in
# it was built at mpmath's default 15 dps. Gate: never_raises_dps_audit.py
# (bean qou-j6gb). Idempotent.
set_compute_dps()

# Exact-arithmetic port (issue #14781). q0 is the proton pin (owner ruling
# 2026-11-28) read through q_parameter; QOU_Q0_ANCHOR=muon switches it.
# The weights y_λ are no longer a float64 solve of the cycle-type system
# (which is rank-deficient for n ≥ 4 under convention D: y_λ = 0 for
# ℓ(λ) > 2): they are Wenzl's closed form
# (`markov_weights_symbolic.y_lambda_symbolic`, exact rational functions
# of q) evaluated at q0 in mpmath, and the characters come from the MPFR
# Hoefsmit kernel. Checked against `pn.tr_m_atomic_mpfr` (exact reduction)
# on the A-fold Borromean braids at A = 2, 3, 4: agreement to 1e-69.
from q_parameter import q_str  # noqa: E402
_MARKOV = HERE / "markov"
if str(_MARKOV) not in sys.path:
    sys.path.insert(0, str(_MARKOV))
import markov_weights_symbolic as _mws  # noqa: E402

DPS = mp.mp.dps
Q0_STR = q_str(DPS)
Q0_MPF = mp.mpf(Q0_STR)


def _q_string(q) -> str:
    """q as a decimal string; a binary float is refused, not rounded in."""
    if isinstance(q, float):
        raise TypeError(
            "solve_jones_markov_h_n takes q as an mpf or a decimal string, "
            "not a float64 (issue #14781)")
    return q if isinstance(q, str) else mp.nstr(mp.mpf(q), DPS)


def partitions_of_descending(n: int) -> list[list[int]]:
    """All partitions of n as descending-sorted lists."""
    shapes = []
    for p in partitions(n):
        parts = sorted(p.items(), reverse=True)
        expanded = []
        for size, count in parts:
            expanded.extend([size] * count)
        shapes.append(expanded)
    return shapes


def cycle_type_braid(parts: list[int]) -> list[tuple[int, int]]:
    """Build a representative braid for cycle type `parts`.

    Each cycle of length c uses generators σ_a, σ_{a+1}, ..., σ_{a+c-2}
    on a fresh strand range. Total braid length = n - r(parts).

    Format: list of (sign, gen_1based) pairs per pyhecke_native.
    """
    word = []
    offset = 0
    for c in parts:
        for k in range(c - 1):
            word.append((1, offset + 1 + k))
        offset += c
    return word


def solve_jones_markov_h_n(n: int, q=None, verbose: bool = False) -> dict:
    """Jones-Markov weights y_λ on H_n(q) at q (default: the pinned q0).

    Closed form (Wenzl's Schur principal specialization, convention D),
    evaluated in mpmath at the compute precision. Returns:
        dict with keys:
            n, q, num_partitions, partitions, y_lambda (decimal strings),
            dims_classical, condition_number (None: no linear solve),
            sum_y_dim, method, elapsed_seconds
    """
    q_s = Q0_STR if q is None else _q_string(q)
    shapes = partitions_of_descending(n)
    P = len(shapes)
    t_start = time.time()
    if verbose:
        print(f"  H_{n}(q): {P} partitions, closed-form y_λ (Wenzl, convention D)...")

    y_sym = _mws.y_lambda_symbolic(n)
    q_sp = sp.Float(q_s, DPS + 10)
    y = []
    for sh in shapes:
        expr = y_sym[tuple(sh)]
        y.append(mp.mpf(0) if expr == 0
                 else mp.mpf(str(sp.N(expr.subs(_mws.Q, q_sp), DPS + 10))))

    # Classical dimensions f^λ (hook length formula), exact integers.
    dims = []
    for sh in shapes:
        hs, _ = _mws.hooks_and_contents(list(sh))
        prod = 1
        for hk in hs:
            prod *= hk
        dims.append(factorial(n) // prod)
    sum_y_dim = mp.fsum(y[i] * dims[i] for i in range(P))

    return {
        "n": n,
        "q": q_s,
        "num_partitions": P,
        "partitions": [list(sh) for sh in shapes],
        "y_lambda": y,
        "dims_classical": dims,
        "condition_number": None,
        "sum_y_dim": sum_y_dim,
        "method": "closed form (Wenzl Schur principal specialization, convention D)",
        "elapsed_seconds": time.time() - t_start,
    }


def tr_M_via_atlas(atlas: dict, word: list[tuple[int, int]], q=None) -> mp.mpf:
    """Apply the Jones-Markov atlas to compute tr_M for an arbitrary braid word.

    Returns Σ_λ y_λ · χ_λ(word) at q, with χ_λ from the MPFR kernel; shapes
    whose weight vanishes identically (ℓ(λ) > 2) are not evaluated.
    """
    q_s = atlas["q"] if q is None else _q_string(q)
    live = [(sh, yv) for sh, yv in zip(atlas["partitions"], atlas["y_lambda"])
            if yv != 0]
    if not live:
        return mp.mpf(0)
    chi_vals = pn.chi_lambdas_braid_mpfr([sh for sh, _ in live], word, q_s, DPS)
    return mp.fsum(yv * mp.mpf(c) for (_, yv), c in zip(live, chi_vals))


# ---- demo: solve H_6 (2H deuteron) on import for sanity ----
if __name__ == "__main__":
    print("=" * 80)
    print("Jones-Markov atlas — demo at H_6 (2H deuteron)")
    print("=" * 80)
    atlas = solve_jones_markov_h_n(6, verbose=True)
    print()
    print(f"  num_partitions = {atlas['num_partitions']}")
    print(f"  method = {atlas['method']}")
    print(f"  Σ y_λ · dim_λ = {mp.nstr(atlas['sum_y_dim'], 20)}  (expected 1)")
    print(f"  elapsed = {atlas['elapsed_seconds']:.3f}s")
    print()
    print("  Sample y_λ:")
    for sh, d, yv in zip(atlas["partitions"][:5], atlas["dims_classical"][:5], atlas["y_lambda"][:5]):
        print(f"    {tuple(sh)} (dim {d}): y = {mp.nstr(yv, 15)}")
