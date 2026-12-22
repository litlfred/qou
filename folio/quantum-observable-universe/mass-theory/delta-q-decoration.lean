import BraidKnotOctonion.HeckeDeltaQ

/-!
# The `δ_q`-decoration of the Iwahori–Hecke algebra

LaTeX label: `def:delta-q-decoration`

`δ_q : H_n(q) → R^{Par(n)}` sends `b` to the tuple `(χ_λ(b))_{λ ⊢ n}` of its characters in the
seminormal representations. The Markov trace is the sum of these coordinates with weights `w_λ`;
`δ_q` keeps them apart.

`BraidKnotOctonion/HeckeCharacterTable.lean` proves that `δ_q` is onto with kernel the span of the
commutators, and that each trace function on `H_n(q)` is `∑_λ c_λ χ_λ` for exactly one `c`.
-/

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.GenericParameter

variable {R : Type*} [CommRing R]

/-- **The `δ_q`-decoration** `b ↦ (χ_λ(b))_λ` on `n + 1` strands, over a commutative ring with
inverse units `q`, `qi` and units `1 − q^m`, `m ≠ 0`. -/
noncomputable def delta_q (q qi : R) (hqi : q * qi = 1) (hq : GenericUnits q) (n : ℕ) :
    Hecke R q qi n →ₗ[R] (Nat.Partition (n + 1) → R) :=
  HeckeDeltaQ.deltaQ qi hqi hq n

end QOU.BraidKnot
