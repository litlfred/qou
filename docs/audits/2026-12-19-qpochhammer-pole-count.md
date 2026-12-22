# The pole side of the pole-to-tetrahedron matching has exactly n points

Bean `qou-mfdq`. Date 2026-12-19.

## Question

Clause (1) of `conj:algebraic-geometric-dilog-equivalence` matches the roots of
`(x; q)_n = ∏_{k<n} (1 − x qᵏ)` with the `n` ideal tetrahedra of a
triangulation of the Φ_q-piece. A bijection needs the algebraic side to be a set
of exactly `n` points. On main, the Lean proves only that each `q^{-k}` is a
root (`denomPolyLocal_roots_explicit`): not that these are all the roots, and
not that they are distinct.

## Result

`QOU/Core/QPochhammerPoleCount.lean`, over any integral domain with `q` a unit (inverses taken in the unit group), sorry-free, axioms
`propext, Classical.choice, Quot.sound`:

| Theorem | Statement |
|---|---|
| `qDenom_eq_zero_iff` | `x` is a root iff `x qᵏ = 1` for some `k < n` (integral domain, no inverses) |
| `pole_eq_of_root_pair` | two indices `j ≤ k` giving the same root force `q^(k−j) = 1` |
| `qDenom_root_iff_pole` | the roots are exactly `(qᵏ)⁻¹` in `Kˣ`, `k < n` |
| `pole_injOn` | these are distinct when `q^d ≠ 1` for `0 < d < n` |
| `qDenom_roots_ncard` | the root set has exactly `n` elements under that condition |
| `qDenom_roots_ncard_lt_of_root_of_unity` | fewer than `n` when `q^d = 1` for some `0 < d < n` |

So the count holds exactly away from roots of unity of order below `n`, and in
particular for every real `q > 1`.

## What this does not do

It does not show that a triangulation with `n` tetrahedra exists, nor that the
roots seed its shapes. That is the open conjecture, carried by
`conj:shared-denominator-cusp-holonomy`. It does not pin what `n` is (Hecke
index, tetrahedron count, truncation order); the block's own note records that
this is still open. No content block is changed.

## Literature first

The root set of the finite q-Pochhammer symbol and its degeneration at roots of
unity are standard: Gasper and Rahman, *Basic Hypergeometric Series*, §1.2;
Andrews, *The Theory of Partitions*, ch. 3. The result here is the formal
statement in this corpus's notation, not a new fact.
