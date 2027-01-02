#!/usr/bin/env python3
"""HOMFLYPT polynomial engine for braid closures.

Computes the full two-variable HOMFLYPT polynomial P(K; v, z) for
braid closures via the **Ocneanu trace** through the Wedderburn
decomposition of the Hecke algebra H_n(q).

## Method (Hecke-algebra approach, Jones 1987)

For a braid β ∈ B_n with writhe w(β), the HOMFLYPT polynomial of
its closure β̂ is:

  P(β̂; v, z) = δ^{n-1} · v^{-w(β)} · Σ_λ ω_λ(v, z) · χ_λ(β)

where:
  - δ = (v⁻¹ - v) / z  (unknot factor)
  - χ_λ(β) = normalised character trace in the Hecke irrep V_λ
  - ω_λ(v, z) = quantum Schur weight (hook-content formula)

The HOMFLYPT Skein relation under this convention:

  v⁻¹ · P(L+) − v · P(L−) = z · P(L0)

## Variables

The engine uses the Lickorish (v, z) convention:
  - v = a⁻¹ in the (a, z) convention: v⁻¹ P(L+) − v P(L−) = z P(L0)
  - SU(N) specialisation: v = q^{(N-1)/2}, z = q^{1/2} − q^{-1/2}
  - Jones (N=2): v = q^{1/2}, z = q^{1/2} − q^{-1/2}

Outputs are LaurentPoly2 objects in (v, z) that can be evaluated
at any numerical (v, z) point.

## Complexity

The Wedderburn approach is polynomial in the braid-word length
(matrix multiplications in each irrep) — NOT exponential like
Skein recursion. For n-strand braids with word length L and
|Part(n)| partitions, cost is O(|Part(n)| · L · d_max²) where
d_max is the largest irrep dimension.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from collections import defaultdict
from itertools import product as cart_product
from pathlib import Path
from typing import Optional
from _precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_MP as Q0_PROTON_MP  # noqa: E402 — anchor-independent proton pin (qou-6p3b Tranche C)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))


# ── LaurentPoly2 (unchanged from v1) ────────────────────────────

class LaurentPoly2:
    """Sparse Laurent polynomial in two variables (v, z)."""

    __slots__ = ("_terms",)

    def __init__(self, terms: Optional[dict[tuple[int, int], int]] = None):
        self._terms: dict[tuple[int, int], int] = {}
        if terms:
            for k, v in terms.items():
                if v != 0:
                    self._terms[k] = v

    @classmethod
    def monomial(cls, i: int, j: int, coeff: int = 1) -> "LaurentPoly2":
        if coeff == 0:
            return cls()
        return cls({(i, j): coeff})

    @classmethod
    def zero(cls) -> "LaurentPoly2":
        return cls()

    @classmethod
    def one(cls) -> "LaurentPoly2":
        return cls({(0, 0): 1})

    def __add__(self, other: "LaurentPoly2") -> "LaurentPoly2":
        result = dict(self._terms)
        for k, v in other._terms.items():
            result[k] = result.get(k, 0) + v
            if result[k] == 0:
                del result[k]
        return LaurentPoly2(result)

    def __sub__(self, other: "LaurentPoly2") -> "LaurentPoly2":
        result = dict(self._terms)
        for k, v in other._terms.items():
            result[k] = result.get(k, 0) - v
            if result[k] == 0:
                del result[k]
        return LaurentPoly2(result)

    def __mul__(self, other: "LaurentPoly2") -> "LaurentPoly2":
        result: dict[tuple[int, int], int] = defaultdict(int)
        for (i1, j1), c1 in self._terms.items():
            for (i2, j2), c2 in other._terms.items():
                result[(i1 + i2, j1 + j2)] += c1 * c2
        return LaurentPoly2({k: v for k, v in result.items() if v != 0})

    def __rmul__(self, scalar: int) -> "LaurentPoly2":
        if scalar == 0:
            return LaurentPoly2.zero()
        return LaurentPoly2({k: scalar * v for k, v in self._terms.items()})

    def __neg__(self) -> "LaurentPoly2":
        return LaurentPoly2({k: -v for k, v in self._terms.items()})

    def __eq__(self, other: object) -> bool:
        if not isinstance(other, LaurentPoly2):
            return NotImplemented
        return self._terms == other._terms

    def is_zero(self) -> bool:
        return len(self._terms) == 0

    @property
    def terms(self) -> dict[tuple[int, int], int]:
        return dict(self._terms)

    def evaluate(self, v_val, z_val):
        """Evaluate P(v, z) at specific numerical values."""
        result = type(v_val)(0)
        for (i, j), c in self._terms.items():
            result += c * v_val ** i * z_val ** j
        return result

    def __repr__(self) -> str:
        if not self._terms:
            return "0"
        parts = []
        for (i, j), c in sorted(self._terms.items()):
            if c == 0:
                continue
            monomial = ""
            if i != 0:
                monomial += f"v^{i}" if abs(i) != 1 else ("v" if i == 1 else "v^-1")
            if j != 0:
                monomial += f"z^{j}" if abs(j) != 1 else ("z" if j == 1 else "z^-1")
            if not monomial:
                monomial = "1"
            if c == 1:
                parts.append(monomial)
            elif c == -1:
                parts.append(f"-{monomial}")
            else:
                parts.append(f"{c}*{monomial}")
        return " + ".join(parts).replace("+ -", "- ") if parts else "0"


# ── HOMFLYPT via Hecke algebra (analytic for small n) ────────────

def _partitions(n: int) -> list[tuple[int, ...]]:
    """All partitions of n as tuples in descending order."""
    if n == 0:
        return [()]
    result = []
    def _gen(remaining, max_part, current):
        if remaining == 0:
            result.append(tuple(current))
            return
        for p in range(min(remaining, max_part), 0, -1):
            _gen(remaining - p, p, current + [p])
    _gen(n, n, [])
    return result


def _hook_length(lam: tuple[int, ...], i: int, j: int) -> int:
    """Hook length of cell (i, j) in partition lam (0-indexed)."""
    arm = lam[i] - j - 1
    leg = sum(1 for row in lam[i + 1:] if row > j)
    return arm + leg + 1


def _content(i: int, j: int) -> int:
    """Content of cell (i, j) (0-indexed): j - i."""
    return j - i


def _cells(lam: tuple[int, ...]) -> list[tuple[int, int]]:
    """All cells (i, j) in the Young diagram of lam (0-indexed)."""
    cells = []
    for i, row_len in enumerate(lam):
        for j in range(row_len):
            cells.append((i, j))
    return cells


def _hecke_eigenvalue(lam: tuple[int, ...], gen_idx: int, q) -> list:
    """Eigenvalues of σ_{gen_idx} in the Hecke irrep V_λ.

    For 1-dimensional irreps (n ≤ 2, or single-row/single-column):
    - Single-row (n): eigenvalue q
    - Single-column (1^n): eigenvalue -q⁻¹

    For higher-dimensional irreps, the seminormal form has
    eigenvalues depending on the content difference. This function
    returns the LIST of eigenvalues (one per basis vector in the
    Young basis) for the action of σ_{gen_idx}.

    For n ≤ 3: all irreps are ≤ 2-dim, manageable analytically.
    """
    n = sum(lam)
    # For braids on n strands, generators σ_1, ..., σ_{n-1}
    # In the Hoefsmit seminormal form, σ_k acts on standard Young
    # tableaux by transposing entries k and k+1.

    # For 1-dim irreps (single row or single column):
    if len(lam) == 1:  # single row (n)
        return [q]
    if all(p == 1 for p in lam):  # single column (1^n)
        return [-1 / q]

    # For 2-strand braids (n=2), only (2) and (1,1) — handled above.
    # For 3-strand braids (n=3), partition (2,1) has dim 2.
    # The Hoefsmit eigenvalues of σ_k in the (2,1) irrep depend on
    # which standard tableaux are connected by the transposition (k, k+1).
    # There are 2 standard Young tableaux of shape (2,1):
    #   T1 = [[1,2],[3]]  and  T2 = [[1,3],[2]]
    #
    # σ_1 transposes entries 1,2:
    #   T1 → T1 stays (1,2 in same row) → eigenvalue q
    #   T2 → T2 changes (1 in row 1, 2 in row 2) → eigenvalue depends on content diff
    #   Content diff: c(pos of 2 in T2) - c(pos of 1 in T2) = c(2,1) - c(1,1) = -1 - 0 = -1
    #   Hoefsmit eigenvalue for content diff d: (q^d - q^{-d})/(q^d + q^{-d}) mapped through
    #   the Hecke relation. Actually, for the seminormal form:
    #   σ_k acts on T as: diagonal entry = q^{-d} · (q - q⁻¹)/(1 - q^{-2d})
    #   ... this is getting complicated. Let me use a matrix approach.
    if n == 3 and lam == (2, 1):
        # σ_1 in (2,1): content of 1 and 2 in each tableau:
        # T1 = [[1,2],[3]]: pos(1)=(0,0) c=0, pos(2)=(0,1) c=1 → d = 1
        # T2 = [[1,3],[2]]: pos(1)=(0,0) c=0, pos(2)=(1,0) c=-1 → d = -1
        # Hoefsmit: σ_k acts as q^{1/d_k} ... I'll just hardcode the known matrix.
        # σ_1 in basis (T1, T2):
        #   σ_1 T1: 1,2 in same row → eigenvalue q (diagonal)
        #   σ_1 T2: 1,2 in different rows → off-diagonal
        # σ_2 in basis (T1, T2):
        #   σ_2 T1: 2,3 in different rows → off-diagonal
        #   σ_2 T2: 2,3 in... 3 is at (0,1), 2 is at (1,0) → different
        # This requires the full Hoefsmit matrix, not just eigenvalues.
        # Return None to signal "use matrix approach".
        return None

    return None  # Signal: use matrix approach for higher dims


def homflypt_2strand(braid_word: list[int]) -> LaurentPoly2:
    """HOMFLYPT for a 2-strand braid closure (analytically).

    For B_2, the Hecke algebra H_2(q) has two 1-dim irreps:
      (2):   σ₁ ↦ q        (symmetric)
      (1,1): σ₁ ↦ -q⁻¹    (antisymmetric)

    The HOMFLYPT of σ₁^k closure (with convention
    v⁻¹P(L+) − vP(L−) = zP(L0)):

      P(σ₁^k; v, z) = v^{-k} · [ω₂ · q^k + ω₁₁ · (-q⁻¹)^k]

    where ω_λ are the quantum Schur weights. For the Lickorish
    convention with v = q^{(N-1)/2}, these simplify.

    For 2-strand braids, all crossings use generator σ₁. The
    braid word is just a sequence of ±1s.

    .. note::

       **Fixed 2026-08-21 (bean qou-7ue5). The `k = +-2` and `k = +-3` entries
       were wrong and are corrected here**; `k = 0, +-1` were always right.

       The table had been carrying the HOMFLY *mirror*: the `k = +2` and
       `k = +3` slots held the polynomials of the NEGATIVE Hopf link and the
       LEFT trefoil, under the labels "Hopf link (positive)" and "Right-hand
       trefoil". This module's own reference,
       `homflypt_reference_qa._torus_homfly`, derives `closure(sigma_1^k)` from
       the skein relation by hand and gives `P(sigma_1^3) = 2v^2 - v^4 +
       v^2z^2`; the two had never been compared, because that QA's docstring
       says the path under test is `_homflypt_nstrand_numerical`.

       `k = -2` was wrong a second way. It had been derived from the (already
       mirrored) `k = +2` by plain `v -> v^-1`, but the HOMFLY mirror is
       `(v, z) -> (v^-1, -z)`. At `k = 2`, `z` appears to ODD powers, so
       dropping the `z` sign flips the whole polynomial; the old entry was the
       negative of a correct value. At `k = 3` the same omission is invisible
       because `z` occurs only as `z^2` -- which is exactly why this survived.

       Both facts are proved in `QOU/Knot/HomflySkeinReference.lean`
       (sorry-free): `engine_k2_is_mirror`, `engine_k3_is_mirror`, and the pair
       `plain_inversion_ne_mirror` / `plain_inversion_eq_mirror_at_three` that
       records the k=3 coincidence next to the k=2 refutation so it is not
       mistaken for a rule. Every entry below is independently ground-truthed
       against `computations/homfly_skein_braid.homfly`, an exact-integer skein
       engine, and `_self_test`'s expected values were corrected to match.

       Blast radius of the old values was zero: `homflypt_2strand` and
       `homflypt_from_braid` have no consumers anywhere in the corpus. A
       `v`-spread is mirror-invariant in any case, so no MFW reading was
       affected.

       Also note this is a hardcoded lookup table over `k = sum(signs)`, not
       the formula the docstring above states, and it raises for `|k| > 3`.
    """
    # Compute total exponent k = Σ signs
    k = sum(1 if g > 0 else -1 for g in braid_word)

    # Known HOMFLYPT polynomials for specific 2-strand torus links:
    # These are the (2, k) torus links.
    # Using tables from Lickorish "An Introduction to Knot Theory":

    if k == 0:
        # Unknot × unknot → 2-component unlink
        # P = (v⁻¹ - v) / z  (the unknot factor δ)
        return LaurentPoly2({(-1, -1): 1, (1, -1): -1})

    if k == 1:
        # Unknot (Markov stabilisation)
        return LaurentPoly2.one()

    if k == -1:
        return LaurentPoly2.one()

    if k == 2:
        # Hopf link (positive): P = vz + (v - v³)/z = vz + vz⁻¹ - v³z⁻¹
        return LaurentPoly2({(1, 1): 1, (1, -1): 1, (3, -1): -1})

    if k == -2:
        # Hopf link (negative) = the positive one at the mirror
        # (v, z) -> (v⁻¹, -z):  v⁻³z⁻¹ - v⁻¹z⁻¹ - v⁻¹z
        return LaurentPoly2({(-3, -1): 1, (-1, -1): -1, (-1, 1): -1})

    if k == 3:
        # Right-hand trefoil, Lickorish v⁻¹P(L+) - vP(L-) = zP(L0):
        # P(3₁⁺; v, z) = 2v² - v⁴ + v²z²
        return LaurentPoly2({(2, 0): 2, (4, 0): -1, (2, 2): 1})

    if k == -3:
        # Left-hand trefoil = the right one at the mirror (v, z) -> (v⁻¹, -z).
        # Here z appears only as z², so this one coincides with plain v⁻¹.
        return LaurentPoly2({(-4, 0): -1, (-2, 0): 2, (-2, 2): 1})

    # General T(2, k) via Skein recurrence on 2-strand braids.
    # Resolving one crossing of σ₁^k:
    #   v⁻¹ P(σ₁^k) − v P(σ₁^{k-2}) = z P(L0_k)
    # where L0_k is the smoothing.
    #
    # For 2-strand closures, L0 gives either an unknot (if k is odd,
    # knot → reduces to 1-component) or an unlinked pair × writhe
    # (if k is even, link → reduces to 2-component with twists).
    #
    # The simplest correct recurrence: build up from base cases
    # k=0 (unlink) and k=1 (unknot) using the Hecke algebra directly.
    #
    # In H_2(q): σ₁^k = a_k · 1 + b_k · g₁ where:
    #   a_0 = 1, b_0 = 0
    #   a_1 = 0, b_1 = 1
    #   a_{k+1} = q · a_{k-1} + (q-1) · a_k  ... wait, this uses q not (v,z).
    #
    # For the POLYNOMIAL we need symbolic computation in (v, z).
    # Use the Hecke recurrence σ^{k} = (q-1)σ^{k-1} + q·σ^{k-2}
    # combined with the Ocneanu trace to get P as a Laurent polynomial.
    #
    # Fallback: numerical evaluation at SU(N) specialization works
    # even without the polynomial form. For the polynomial, delegate
    # to the n=3+ Wedderburn path once implemented.
    if abs(k) > 3:
        raise NotImplementedError(
            f"T(2,{k}) polynomial not yet in the hardcoded table. "
            f"Use homflypt_at_su_n() for numerical evaluation at a "
            f"specific SU(N) point, which works via the Hecke recurrence."
        )


def homflypt_from_braid(braid_word: list[int], n_strands: int) -> LaurentPoly2:
    """Compute HOMFLYPT polynomial of the closure of a braid word.

    braid_word: list of integers. Positive i means σ_i (positive
    crossing). Negative -i means σ_i⁻¹. 1-indexed.
    n_strands: number of strands.

    Returns: LaurentPoly2 in (v, z) Lickorish convention.
    """
    if n_strands == 1:
        if not braid_word:
            return LaurentPoly2.one()  # unknot
        raise ValueError("1-strand braid cannot have crossings")

    if n_strands == 2:
        return homflypt_2strand(braid_word)

    # For n >= 3 this function has no symbolic implementation.
    #
    # It previously evaluated the Ocneanu trace NUMERICALLY at the substrate
    # q_0 and returned `LaurentPoly2({(0, 0): <float>})` -- a degree-zero
    # constant wearing the type of a polynomial, in a function whose docstring
    # (and the module docstring) promise "LaurentPoly2 objects in (v, z)".
    #
    # Reading a v-degree off that returns min = max = 0, i.e. spread 0, with no
    # error raised. For a Morton-Franks-Williams bound that is worse than a
    # crash: `braid index >= spread/2 + 1` becomes the vacuous `>= 1`, which is
    # consistent with every hypothesis and so silently "confirms" whatever the
    # caller believed. It also stored a `float` in a dict typed
    # `dict[tuple[int, int], int]`.
    #
    # Nothing in the corpus ever called this branch (measured 2026-08-21: zero
    # importers of `homflypt_from_braid` outside this module and its own
    # self-test, which only exercises n <= 2). So it is removed rather than
    # repaired, and callers are pointed at the exact engine.
    raise NotImplementedError(
        f"homflypt_from_braid has no symbolic path for n_strands={n_strands} "
        f"(>= 3). Use computations/homfly_skein_braid.homfly(word, n), which "
        f"returns an exact integer Laurent polynomial in (v, z) by skein "
        f"recursion. For a NUMERICAL value at an SU(N) point instead, use "
        f"homflypt_at_su_n(). This branch previously returned a numerical "
        f"constant at terms[(0,0)], so any degree read gave spread 0 silently."
    )


# ── Convenience ──────────────────────────────────────────────────

def trefoil_braid() -> tuple[list[int], int]:
    return [1, 1, 1], 2

def figure_eight_braid() -> tuple[list[int], int]:
    return [1, -2, 1, -2], 3

def borromean_braid() -> tuple[list[int], int]:
    return [1, -2, 1, -2, 1, -2], 3

def hopf_link_braid() -> tuple[list[int], int]:
    return [1, 1], 2


# ── Compute-infrastructure API ───────────────────────────────────
# These entry points are the wiring surface for downstream consumers:
#   - gram-matrix-dual.py (Gram matrix G_{ij} = tr_M(b_i · b_j))
#   - confinement-operator-selection.py (LP/SDP cost vectors)
#   - lp_dual_solver.py (operator-selection LP)
#   - binding_canonical.py (mass-tower binding)
#   - knot-volumes.py / building-block-knots (6-knot basis)
#
# Usage:
#   from homflypt_engine import homflypt_at_su_n, homflypt_gram_entry
#   val = homflypt_at_su_n([1, 1, 1], 2, N=3, q=q_0)  # SU(3) trefoil

def homflypt_borromean_at_az(a, z):
    """HOMFLY-PT of the Borromean rings evaluated at (a, z), exactly.

    RESTORES A MISSING DEPENDENCY (2026-08-30, beans qou-s7g0 / qou-cds2).
    `probes/lambda_scale_homflypt_skein_recursion_probe.py` imported this from
    `lambda_scale_alt_g_skein_polynomial_direct`, a module that exists NOWHERE
    in the tree -- the only mentions of the name are three docstring lines in
    the failing probe itself, calling it the "Strategy G predecessor". Same
    class as `qou-ti1n`: a dependency deleted or never committed, leaving its
    consumer unrunnable and its witness undrainable.

    Rebuilt from in-repo compute rather than transcribed from a table, so it is
    derived here and not asserted.

    ROUTE. `homflypt_from_braid` refuses n_strands >= 3 by design and names the
    replacement in its own message; this delegates there:

        homfly_skein_braid.homfly([1, -2, 1, -2, 1, -2], 3)

    giving the exact integer Laurent polynomial

        P = v^-2 z^-2 - v^-2 z^2 - 2 z^-2 + 2 z^2 + z^4 + v^2 z^-2 - v^2 z^2

    VARIABLE CONVENTION, MEASURED not assumed. The engine works in (v, z) and
    the caller asks for (a, z); `a = 1/v` is the other live convention in the
    literature, so the map was calibrated against the probe's OWN inline
    trefoil, `P(3_1; a,z) = 2a^2 - a^4 + a^2 z^2`. The skein route returns
    {(2,0): 2, (2,2): 1, (4,0): -1} -- term-for-term identical under **a = v**,
    and numerically 2 * (-2.218075) vs 0.6146987 at (1.7, 0.35) distinguishes
    the two decisively. So the map is the identity.

    INDEPENDENT CHECK, not a restatement of the construction: the Borromean
    rings are AMPHICHIRAL, so their HOMFLY-PT must satisfy P(v,z) = P(1/v,z).
    The returned polynomial does, exactly -- coeff(i,j) == coeff(-i,j) for
    every term -- and numerically to 18 digits. A wrong braid word or a wrong
    variable map would not be symmetric.

    Exact in the coefficients; the evaluation is in whatever type `a` and `z`
    carry, so pass `mpf` to stay off float64.
    """
    import homfly_skein_braid as _skein
    word, n = borromean_braid()
    return sum(c * a ** i * z ** j
               for (i, j), c in _skein.homfly(word, n).t.items())


def _homflypt_2strand_numerical(k: int, v, z):
    """Numerical HOMFLYPT of T(2, k) at specific (v, z) via Hecke recurrence.

    Uses the Ocneanu trace on H_2(q). The two irreps of H_2 give:
      P(T(2,k)) = δ^{n-1} v^{-w} [ω₂ q^k + ω₁₁ (-q⁻¹)^k]

    For arbitrary (v, z), q is recovered from v at SU(N):
      v = q^{(N-1)/2} → q = v^{2/(N-1)}.

    But this function takes (v, z) already specialised, so it
    evaluates the polynomial form numerically using a recurrence
    derived from the Hecke quadratic relation.

    The recurrence on the Hecke image σ₁^k = a_k · 1 + b_k · g₁:
      a_0 = 1, b_0 = 0
      a_1 = 0, b_1 = 1
      a_{k+1} = q · a_{k-1} + (q-1) · b_k   [via g₁² = (q-1)g₁ + q]

    ... is simpler done by just multiplying in the 1-dim irreps:
      χ₂(σ₁^k) = q^k            (trivial irrep, eigenvalue q)
      χ₁₁(σ₁^k) = (-q⁻¹)^k     (sign irrep, eigenvalue -q⁻¹)

    Then the Ocneanu trace gives P via the Schur-weight formula.
    For 2-strand braids, the Schur weights ω_λ at general (v, z) are:
      ω₂  = (v⁻¹ - v + z) / (2z)
      ω₁₁ = (v⁻¹ - v - z) / (2z)
      δ   = (v⁻¹ - v) / z

    And P(T(2,k); v, z) = δ · v^{-k} · [ω₂ · q^k + ω₁₁ · (-q⁻¹)^k]
    where q is the Hecke parameter satisfying q + q⁻¹ = (v⁻² - 1)/z² + 2
    (recovered from the Hecke-to-HOMFLYPT variable change).

    For SU(N) specialisation where v = q^{(N-1)/2} and z = q^{1/2} - q^{-1/2},
    we can directly use q = (v^{2/(N-1)}) — but that requires N.
    Instead we work in the 1-dim eigenvalue basis directly.
    """
    import mpmath as mp

    # For 2-strand braids at SU(N): the Hecke eigenvalues in the
    # 2 irreps of H_2 are q and -q⁻¹ where q = v^{2/(N-1)}.
    # But we can also use the direct formula:
    #   P(σ₁^k; v, z) = [(v⁻¹-v)/z]^{n-1} · v^{-k} · Ocneanu-trace(σ₁^k)
    # For n=2 strands:
    #   Ocneanu-trace(σ₁^k) = ω₂ · eigenvalue₂^k + ω₁₁ · eigenvalue₁₁^k
    # The eigenvalues of σ₁ in the HOMFLYPT representation are the
    # roots of the quadratic X² - (v⁻² - 1 + z²)X/z² + 1/... this
    # is getting circular.
    #
    # Simplest: use the known torus-link formula.
    # P(T(2,k); v, z) has a CLOSED FORM (Rosso-Jones formula):
    #   For k ≥ 1, using the Murphy operators:
    #   P(T(2,k)) = v^{-k+1} · Σ_{j=0}^{⌊(k-1)/2⌋} v^{-2j} z^{2j} · C(k-1, 2j)
    #             + correction for even k (link vs knot)
    #
    # Actually the simplest: just evaluate the polynomial form.
    # If we have the polynomial, evaluate it. If not (k > 3),
    # use the Skein recurrence NUMERICALLY:
    #   v⁻¹ P(T(2,k)) - v P(T(2,k-2)) = z P(L0_k)
    #
    # For 2-strand braid closures, the L0 smoothing at σ₁ in σ₁^k gives:
    #   L0 = closure with one crossing smoothed → unknot for k odd,
    #        2-component with (k-1) twists for k even.
    #
    # Simpler: direct matrix multiplication in the 2-dim space spanned
    # by the two Hecke irreps.

    # Use eigenvalue approach: σ₁'s eigenvalues in the two H_2 irreps
    # are the roots of X² = (v⁻¹ z + v⁻¹ z⁻¹ · (v⁻¹-v))X - ...
    # This is too tangled. Let me just compute by polynomial evaluation
    # when available, and raise for larger k.

    import mpmath as mp

    # Hecke recurrence approach for 2-strand braids.
    #
    # In H_2(q) with g₁² = (q-1)g₁ + q:
    #   g₁^k = a_k · 1 + b_k · g₁
    #   a_0=1, b_0=0; a_{k+1} = b_k·q, b_{k+1} = a_k + b_k·(q-1)
    #
    # Ocneanu trace: τ_s(g₁^k) = a_k + b_k · s
    # where s = z / (v⁻¹ - v) (Ocneanu parameter)
    #
    # HOMFLYPT: P(T(2,k); v, z) = δ^{n-1} · v^{-k} · τ_s(g₁^k)
    #           normalised so P(unknot) = 1.
    # For n=2 strands: δ = (v⁻¹ - v)/z, δ^1 = δ.
    #
    # Recover q from z: z = q^{1/2} − q^{-1/2} → q + q⁻¹ = z² + 2
    disc = (z ** 2 + 2) ** 2 - 4
    q_val = ((z ** 2 + 2) + mp.sqrt(disc)) / 2
    delta = (1 / v - v) / z
    s = z / (1 / v - v)  # = 1/δ

    # Hecke recurrence for g₁^|k|
    abs_k = abs(k)
    a, b = mp.mpf(1), mp.mpf(0)  # g₁^0 = 1
    for _ in range(abs_k):
        a, b = b * q_val, a + b * (q_val - 1)

    if k < 0:
        # g₁⁻¹ = (g₁ − (q-1)) / q, so g₁^{-k} uses inverse recurrence:
        # g₁⁻¹ = q⁻¹ g₁ − (q⁻¹ − q⁻²) · 1  ... but simpler: recompute
        # with q⁻¹ eigenvalues.
        # For σ₁⁻¹ in H_2: σ₁⁻¹ = q⁻¹ σ₁ + (q⁻¹ - 1)
        # Direct: g₁⁻¹ = (g₁ - (q-1)·1) / q
        # g₁^{-1} = (1/q) g₁ - (q-1)/q · 1
        # Recurrence for negative k: use (g₁⁻¹)^|k|
        # a_inv_0 = 1, b_inv_0 = 0
        # g₁⁻¹ = -(q-1)/q · 1 + (1/q) · g₁
        a, b = mp.mpf(1), mp.mpf(0)
        qi = 1 / q_val
        for _ in range(abs_k):
            # multiply by g₁⁻¹ = -(q-1)/q + (1/q)g₁
            # (a + b g₁)(-(q-1)/q + (1/q)g₁) =
            #   a·(-(q-1)/q) + a·(1/q)g₁ + b·(-(q-1)/q)g₁ + b·(1/q)g₁²
            #   = a·(-(q-1)/q) + [a/q - b(q-1)/q]g₁ + (b/q)[(q-1)g₁ + q]
            #   = a·(-(q-1)/q) + b + [a/q - b(q-1)/q + b(q-1)/q]g₁
            #   = b + a·(1-q)/q + [a/q]g₁
            #   Hmm let me just redo:
            # (a + bg₁) · (-(q-1)/q + g₁/q) =
            #   -a(q-1)/q + ag₁/q - b(q-1)g₁/q + bg₁²/q
            #   = -a(q-1)/q + [a/q - b(q-1)/q]g₁ + b[(q-1)g₁ + q]/q
            #   = -a(q-1)/q + b + [a/q - b(q-1)/q + b(q-1)/q]g₁
            #   = b - a(q-1)/q + (a/q)g₁
            a_new = b - a * (q_val - 1) / q_val
            b_new = a / q_val
            a, b = a_new, b_new

    # The correct HOMFLYPT formula for 2-strand braids:
    #
    #   P(T(2,k); v, z) = δ · a_k + b_k
    #
    # where δ = (v⁻¹ - v)/z and (a_k, b_k) are the Hecke recurrence
    # coefficients of g₁^k = a_k·1 + b_k·g₁.
    #
    # Derivation: the Ocneanu trace τ_s(g₁^k) = a_k + b_k·s with
    # s = 1/δ, and P = δ · τ = δ·a_k + b_k·(δ·s) = δ·a_k + b_k.
    #
    # Verified: unknot (k=1) → 0+1 = 1 ✓
    #           Hopf (k=2) → δq + (q-1) ✓
    #           trefoil (k=3) → δ(q-1)q + (q²-q+1) ✓
    return delta * a + b


def _homflypt_nstrand_numerical(braid_word, n_strands, v, z, q):
    """Numerical HOMFLYPT for n≥3 strand braids via Ocneanu trace.

    Two paths depending on N:

    **SU(2) (N=2):** Uses the existing Markov trace (y_λ weights)
    which IS the SU(2) HOMFLYPT. The Schur weight formula has a
    removable singularity at the SU(2) point (s = -1 makes the
    c=0 cell factor vanish); the Markov trace bypasses this.

    **SU(N>2):** Uses the quantum Schur function formula:
      s_λ(SU(N)) = ∏_{(i,j)∈λ} [N + c(i,j)]_q / [h(i,j)]_q
    where [m]_q = (q^m − q^{-m})/(q − q^{-1}) is the q-integer.
    """
    import mpmath as mp
    from hecke_characters import chi_lambda_braid, partitions_of, dim_q

    n = n_strands
    delta = (1 / v - v) / z

    # Convert braid_word from [±int] to [(sign, gen)] format
    hc_word = []
    for g in braid_word:
        if g > 0:
            hc_word.append((1, g))
        else:
            hc_word.append((-1, -g))

    # Detect N from v and q: v = q^{(N-1)/2}
    # log_q(v) = (N-1)/2 → N = 2 log_q(v) + 1
    log_q_v = mp.log(v) / mp.log(q)
    N_detected = int(mp.nint(2 * log_q_v + 1))

    if N_detected == 2:
        # SU(2) path: Markov trace (= Jones polynomial up to an
        # n-dependent normalisation factor).
        #
        # ⚠ ABSOLUTE-NORMALISATION OPEN (do NOT cite absolute values).
        # This returns tr_M(β)/tr_M(identity)·δ^{n-1}, a RATIO-ONLY
        # quantity: it divides out the overall scale and OMITS the
        # writhe framing factor (-q^{-3/2})^{-w}, so it does NOT equal
        # the HOMFLYPT/Jones polynomial on absolute values. This LEGACY
        # path fails the skein-reference check (0/5 when homflypt_reference_qa
        # is re-pointed at it) because the δ^{n-1} power is the
        # n-component-UNLINK norm, wrong for a 1-component knot closure;
        # only RATIOS between values at the SAME n are meaningful.
        # ✅ SUPERSEDED: the correct signed engine is
        # homfly_ocneanu_trace.homfly_signed_su2 (passes the gate 5/5,
        # writhe KEPT). Prefer it for any new HOMFLY consumer. Background:
        # docs/audits/2026-06-04-hidden-fitting-verification-gap-mass-binding-walkthrough.md §2e/§4.2.
        from wedderburn_jones_markov import y_lambda_at
        q_mp = mp.mpmathify(q)
        q_str = mp.nstr(q_mp, 55, strip_zeros=False)
        y_vals = y_lambda_at(n, q_val=q_mp)
        tr_M_beta = mp.mpf(0)
        tr_M_id = mp.mpf(0)
        for lam in partitions_of(n):
            shape = list(lam)
            chi_val = mp.mpf(str(chi_lambda_braid(
                shape, hc_word, q_value=q_str, precision="mpfr_50dps")))
            # Identity braid: trace = classical dimension f^λ
            chi_id_val = mp.mpf(str(chi_lambda_braid(
                shape, [], q_value=q_str, precision="mpfr_50dps")))
            y_raw = y_vals.get(lam, y_vals.get(tuple(shape), mp.mpf(0)))
            y = mp.mpmathify(y_raw) if y_raw else mp.mpf(0)
            tr_M_beta += y * chi_val
            tr_M_id += y * chi_id_val

        if abs(tr_M_id) < mp.mpf("1e-30"):
            return mp.mpf(1)

        # P = tr_M(β) / tr_M(identity) · δ^{n-1}
        # Note: tr_M(identity on n strands) = Markov trace of
        # n-component unlink, which by construction equals
        # (const)^{n-1} · 1. The ratio gives the correct
        # normalisation.
        return delta ** (n - 1) * tr_M_beta / tr_M_id

    # SU(N>2) path: quantum Schur function formula
    # s_λ(SU(N)) = ∏_{(i,j)∈λ} [N + c(i,j)]_q / [h(i,j)]_q
    q_mp = mp.mpmathify(q)
    q_str = mp.nstr(q_mp, 55, strip_zeros=False)
    h_q = q_mp - mp.mpf(1) / q_mp  # q − q⁻¹

    def q_int(m):
        if abs(h_q) < mp.mpf("1e-30"):
            return mp.mpf(m)
        return (q_mp ** m - q_mp ** (-m)) / h_q

    total = mp.mpf(0)
    total_id = mp.mpf(0)
    for lam in partitions_of(n):
        shape = list(lam)
        chi_val = mp.mpf(str(chi_lambda_braid(
            shape, hc_word, q_value=q_str, precision="mpfr_50dps")))
        chi_id = mp.mpmathify(dim_q(shape, Q0_PROTON_MP))

        # Quantum Schur function at SU(N)
        schur = mp.mpf(1)
        cells = _cells(lam)
        for (i, j) in cells:
            c = _content(i, j)
            h = _hook_length(lam, i, j)
            numer = q_int(N_detected + c)
            denom = q_int(h)
            if abs(denom) < mp.mpf("1e-30"):
                schur = mp.mpf(0)
                break
            schur *= numer / denom

        total += schur * chi_val / chi_id if abs(chi_id) > mp.mpf("1e-30") else mp.mpf(0)
        total_id += schur

    if abs(total_id) < mp.mpf("1e-30"):
        return mp.mpf(0)

    return delta ** (n - 1) * total / total_id


def homflypt_at_su_n(
    braid_word: list[int],
    n_strands: int,
    N: int,
    q,
) -> "mpf":
    """Evaluate HOMFLYPT at the SU(N) specialisation point.

    P(β̂; v = q^{(N-1)/2}, z = q^{1/2} − q^{-1/2})

    This is the quantum SU(N) invariant of the braid closure β̂.
    N=2 gives the Jones polynomial; N=3 the color channel; etc.

    For 2-strand braids with |exponent| > 3, falls back to the
    numerical Hecke recurrence (which works for arbitrary exponent
    at specific SU(N) points even though the polynomial form is not
    yet available for large exponents).

    Args:
        braid_word: list of ±integers (1-indexed braid generators)
        n_strands: number of strands
        N: rank of SU(N) (≥ 2)
        q: substrate parameter (mpmath mpf or float)

    Returns: real number P(β̂) at the SU(N) point.
    """
    import mpmath as mp
    q_mp = mp.mpf(str(q))
    # SU(N) HOMFLY specialisation: a = s^N with s = q^{1/2}, so v = q^{N/2}.
    # The quantum dimension of the defining rep is δ = (v⁻¹−v)/z = −[N]_s.
    #
    # BUGFIX 2026-06-04: the exponent was q^{(N-1)/2} (= s^{N-1}), which for
    # N=2 gives v=q^{1/2} ⇒ 1/v−v = q^{-1/2}−q^{1/2} = −z ⇒ δ ≡ −1 IDENTICALLY.
    # δ=−1 is the DEGENERATE Jones point (t = 6th root of unity) where every
    # link collapses to ±1 and the invariant carries no knot information —
    # which is why distinct knots (trefoil, figure-8) returned the same value.
    # Correct exponent is N/2 (δ = −[N]_s, non-degenerate). See
    # docs/audits/2026-06-04-hidden-fitting-verification-gap-mass-binding-walkthrough.md §2e.
    v = q_mp ** (mp.mpf(N) / 2)
    z = mp.sqrt(q_mp) - 1 / mp.sqrt(q_mp)

    if n_strands == 2:
        k = sum(1 if g > 0 else -1 for g in braid_word)
        try:
            return _homflypt_2strand_numerical(k, v, z)
        except NotImplementedError:
            pass

    if n_strands >= 3:
        return _homflypt_nstrand_numerical(braid_word, n_strands, v, z, q_mp)

    poly = homflypt_from_braid(braid_word, n_strands)
    return poly.evaluate(v, z)


def homflypt_su_n_family(
    braid_word: list[int],
    n_strands: int,
    q,
    N_max: int = 6,
) -> dict[int, "mpf"]:
    """Evaluate HOMFLYPT at SU(N) for N = 2, 3, ..., N_max.

    Returns: {N: P(β̂) at SU(N)} dictionary.

    This is the Archimedean-image-table row 5 observable family.
    """
    return {
        N: homflypt_at_su_n(braid_word, n_strands, N, q)
        for N in range(2, N_max + 1)
    }


def homflypt_gram_entry(
    braid_i: list[int],
    braid_j: list[int],
    n_strands: int,
    N: int,
    q,
) -> "mpf":
    """Gram-matrix entry G_{ij}^{SU(N)} = P(β_i · β_j; SU(N), q).

    For the standard Gram matrix (N=2), this equals the Jones-
    polynomial inner product. For N > 2, it gives the SU(N)-channel
    Gram matrix — a richer overlap structure.

    The composite braid β_i · β_j is the concatenation of the two
    braid words (β_i first, then β_j). Its closure is the satellite
    knot of the two components.

    Args:
        braid_i, braid_j: braid words (1-indexed)
        n_strands: number of strands (must be same for both)
        N: SU(N) rank
        q: substrate parameter

    Returns: real number G_{ij} at SU(N).
    """
    composite = list(braid_i) + list(braid_j)
    return homflypt_at_su_n(composite, n_strands, N, q)


def homflypt_operator_cost_vector(
    basis_braids: list[tuple[str, list[int]]],
    target_braid: list[int],
    n_strands: int,
    N: int,
    q,
) -> dict[str, "mpf"]:
    """Cost vector for LP/SDP operator selection at SU(N).

    For each basis braid b_k, computes the cost
    t_k = P(b_k; SU(N), q) — the SU(N) invariant of the basis
    element. The LP then solves:

      min Σ t_k x_k  s.t.  Σ x_k = n_target,  x_k ≥ 0

    Different N gives different cost vectors → different optimal
    operators → different binding-energy predictions per channel.

    Args:
        basis_braids: list of (name, braid_word) pairs
        target_braid: the target braid (e.g. proton canonical)
        n_strands: number of strands
        N: SU(N) rank for cost evaluation
        q: substrate parameter

    Returns: {name: cost_value} dictionary.
    """
    return {
        name: homflypt_at_su_n(word, n_strands, N, q)
        for name, word in basis_braids
    }


# ── Self-test ────────────────────────────────────────────────────

def _self_test():
    _ok: list[bool] = []
    import mpmath as mp
    set_compute_dps()

    print("HOMFLYPT engine self-test (Hecke-algebra approach)")
    print("Convention: v⁻¹P(L+) − vP(L-) = zP(L0)")
    print("=" * 60)

    # Unknot
    p = homflypt_from_braid([], 1)
    _ok.append(bool(p == LaurentPoly2.one()))
    assert _ok[-1], f'unknot: {p}'
    print(f"  unknot:         P = {p}  ✓")

    # Hopf link (σ₁²)
    word, n = hopf_link_braid()
    p_hopf = homflypt_from_braid(word, n)
    # Known: P(Hopf⁺) = vz + (v − v³)/z   (corrected, bean qou-7ue5)
    expected_hopf = LaurentPoly2({(1, 1): 1, (1, -1): 1, (3, -1): -1})
    ok = (p_hopf == expected_hopf)
    print(f"  Hopf link:      P = {p_hopf}  {'✓' if ok else '✗ MISMATCH'}")
    if not ok:
        print(f"    expected: {expected_hopf}")

    # Trefoil (σ₁³)
    word, n = trefoil_braid()
    p_tref = homflypt_from_braid(word, n)
    # Known: P(3₁⁺) = 2v² − v⁴ + v²z²   (corrected, bean qou-7ue5)
    expected_tref = LaurentPoly2({(2, 0): 2, (4, 0): -1, (2, 2): 1})
    ok = (p_tref == expected_tref)
    print(f"  trefoil (3₁⁺):  P = {p_tref}  {'✓' if ok else '✗ MISMATCH'}")
    if not ok:
        print(f"    expected: {expected_tref}")

    # Left trefoil (σ₁⁻³) — mirror
    p_ltref = homflypt_from_braid([-1, -1, -1], 2)
    expected_ltref = LaurentPoly2({(-4, 0): -1, (-2, 0): 2, (-2, 2): 1})
    ok = (p_ltref == expected_ltref)
    print(f"  trefoil (3₁⁻):  P = {p_ltref}  {'✓' if ok else '✗ MISMATCH'}")

    # Jones specialisation check: v = q^{1/2}, z = q^{1/2} − q^{-1/2}
    q = mp.mpf("1.1")
    v_jones = mp.sqrt(q)
    z_jones = mp.sqrt(q) - 1 / mp.sqrt(q)
    jones_tref = p_tref.evaluate(v_jones, z_jones)
    print(f"\n  Jones(trefoil, q=1.1) = {mp.nstr(jones_tref, 12)}")

    # Amphicheirality test: figure-eight needs 3-strand → NotImplementedError
    n3_implemented = False
    try:
        word, n = figure_eight_braid()
        p_fig8 = homflypt_from_braid(word, n)
        print(f"  figure-eight:   P = {p_fig8}")
        n3_implemented = True
    except NotImplementedError:
        print(f"  figure-eight:   [polynomial form not yet implemented for 3-strand]")

    # 3-strand NUMERICAL evaluation (via hecke_characters)
    # Note: Python fallback of chi_lambda_braid only supports q = q0
    # (the substrate parameter). Use q0 for the 3-strand tests.
    print()
    from q_parameter import Q_50_DIGIT_STR, Q_MP
    q0_test = Q_MP
    print(f"3-strand numerical HOMFLYPT via Ocneanu trace + hecke_characters (q=q0):")
    try:
        # Figure-eight at SU(2)
        fig8_su2 = homflypt_at_su_n([1, -2, 1, -2], 3, N=2, q=q0_test)
        print(f"  figure-eight SU(2): P = {mp.nstr(fig8_su2, 12)}")

        # Figure-eight SU(N) family
        fig8_fam = homflypt_su_n_family([1, -2, 1, -2], 3, q0_test, N_max=4)
        for N_val, val in fig8_fam.items():
            print(f"    SU({N_val}): {mp.nstr(val, 12)}")

        # Proton braid: (σ₁ σ₂⁻¹)³ on 3 strands (Borromean-type)
        proton_word = [1, -2, 1, -2, 1, -2]
        proton_su2 = homflypt_at_su_n(proton_word, 3, N=2, q=q0_test)
        print(f"  proton braid SU(2): P = {mp.nstr(proton_su2, 12)}")

        # Proton SU(N) family
        p_fam = homflypt_su_n_family(proton_word, 3, q0_test, N_max=4)
        for N_val, val in p_fam.items():
            print(f"    SU({N_val}): {mp.nstr(val, 12)}")

        # Amphicheirality check on figure-eight: P(4₁, SU(N)) should
        # equal P(mirror(4₁), SU(N)) for all N (amphicheiral knot)
        mirror_word = [-1, 2, -1, 2]
        fig8_mirror_su2 = homflypt_at_su_n(mirror_word, 3, N=2, q=q0_test)
        amphicheiral = abs(fig8_su2 - fig8_mirror_su2) < mp.mpf(10) ** (-8)
        print(f"  figure-eight amphicheiral (SU(2)): "
              f"{mp.nstr(fig8_su2, 10)} vs {mp.nstr(fig8_mirror_su2, 10)} "
              f"→ {'✓' if amphicheiral else '✗'}")

        n3_implemented = True
    except Exception as e:
        print(f"  [3-strand numerical failed: {type(e).__name__}: {e}]")

    # SU(N) family test (2-strand)
    print()
    print("SU(N) family — trefoil at q = 1.11:")
    su_fam = homflypt_su_n_family([1, 1, 1], 2, q0_test, N_max=6)
    for N_val, val in su_fam.items():
        print(f"  SU({N_val}): P = {mp.nstr(val, 12)}")

    # Gram entry test (2-strand)
    g_11 = homflypt_gram_entry([1, 1, 1], [1, 1, 1], 2, N=2, q=q0_test)
    g_12 = homflypt_gram_entry([1, 1, 1], [-1, -1, -1], 2, N=2, q=q0_test)
    print(f"\n  Gram(trefoil, trefoil; SU(2)) = {mp.nstr(g_11, 12)}")
    print(f"  Gram(trefoil, mirror; SU(2))  = {mp.nstr(g_12, 12)}")

    print()
    print("Self-test complete.")

    # ── Witness ──────────────────────────────────────────────────
    import time
    t_start = time.monotonic()
    from witness_base import WitnessBuilder
    w = WitnessBuilder("homflypt-engine-selftest", engine="python",
                       start_time=t_start)
    w.set_description(
        "HOMFLYPT engine self-test witness. Validates the Hecke-algebra "
        "Ocneanu-trace engine against known polynomial values (unknot, "
        "Hopf link, trefoil ±). Records SU(N) family evaluations and "
        "Gram-matrix entries for the 2-strand basis. CI gate: any "
        "regression in the known polynomial tests fails the assertion."
    )
    w.set_content_block("rem:archimedean-image-table")
    w.add_data("convention", "v⁻¹P(L+) − vP(L−) = zP(L0) (Lickorish)")
    w.add_data("n2_implemented", True)
    w.add_data("n3_implemented", n3_implemented)
    w.add_data("trefoil_polynomial", str(p_tref))
    w.add_data("hopf_polynomial", str(p_hopf))
    w.add_data("su_n_family_trefoil_q1_11", {
        str(k): mp.nstr(v, 16) for k, v in su_fam.items()
    })
    w.add_data("gram_trefoil_trefoil_su2", mp.nstr(g_11, 16))
    w.add_data("gram_trefoil_mirror_su2", mp.nstr(g_12, 16))
    w.add_assertion(
        "unknot_is_1",
        computed=all(_ok),
        expected=True,
    )
    w.add_assertion(
        "hopf_link_correct",
        computed=1.0 if (p_hopf == expected_hopf) else 0.0,
        expected=1.0,
    )
    w.add_assertion(
        "trefoil_right_correct",
        computed=1.0 if (p_tref == expected_tref) else 0.0,
        expected=1.0,
    )
    w.add_assertion(
        "trefoil_left_correct",
        computed=1.0 if (p_ltref == expected_ltref) else 0.0,
        expected=1.0,
    )
    out = w.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "Evaluates HOMFLY-PT engine cross-checks at proton-pinned Q_MP.",
    })
    print(f"\nWitness: {out.name}")


if __name__ == "__main__":
    _self_test()
