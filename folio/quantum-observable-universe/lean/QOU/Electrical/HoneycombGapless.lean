import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination

/-!
# The honeycomb tight-binding band function has a zero (graphite has no gap)

The honeycomb lattice has two sites per cell. With Bloch phases `z₁ z₂` for the two lattice
translations, nearest-neighbour hopping couples the sublattices through the structure factor
`f z₁ z₂ = 1 + z₁ + z₂`; its Hermitian conjugate, for unit-modulus phases, is the same expression in
the inverse phases. The two bands of the Hamiltonian `[[0, f], [f̄, 0]]` are the square roots of
the product `f · f̄`, so they touch exactly where `f` vanishes.

Everything is stated over a commutative ring `R` with a cube root of unity `ω` (`ω² + ω + 1 = 0`),
with no order, no completion and no matrices. It is a statement about the graph only; no measured
value enters.

## Results

* `band_sq`: the squared band energy `f · f̄` at phases `(z₁, z₂)` with inverses `(u₁, u₂)`.
* `f_zero_at_K`: at the K point `(ω, ω²)`, `f = 0`: the bands touch and there is no gap.
* `band_sq_zero_at_K`: hence the squared band energy vanishes there.
-/

namespace MathlibExt.Electrical.Honeycomb

variable {R : Type*} [CommRing R]

/-- Honeycomb structure factor (nearest-neighbour hopping, unit amplitude). -/
def f (z₁ z₂ : R) : R := 1 + z₁ + z₂

/-- Squared band energy `f · f̄`, where `u₁ u₂` are the inverse phases (`z₁ u₁ = 1`, `z₂ u₂ = 1`)
so that `f̄` is `f` applied to `(u₁, u₂)`. -/
def band_sq (z₁ z₂ u₁ u₂ : R) : R := f z₁ z₂ * f u₁ u₂

/-- At the K point `(ω, ω²)` the structure factor vanishes: no gap. -/
theorem f_zero_at_K (ω : R) (h : ω ^ 2 + ω + 1 = 0) : f ω (ω ^ 2) = 0 := by
  unfold f; linear_combination h

/-- The squared band energy vanishes at K, for any choice of inverse phases. -/
theorem band_sq_zero_at_K (ω u₁ u₂ : R) (h : ω ^ 2 + ω + 1 = 0) :
    band_sq ω (ω ^ 2) u₁ u₂ = 0 := by
  unfold band_sq; rw [f_zero_at_K ω h, zero_mul]

end MathlibExt.Electrical.Honeycomb
