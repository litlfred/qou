import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.LinearCombination

/-!
# Averages and double sums along the orbits of maps

The average of a function along the first `n` points of an orbit (`bav`), and the double sum of a
function over two orbits (`orbitSum`), which is a multiple of an average of averages
(`orbitSum_eq`). The maps act on any type: no measure is used.
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

variable {Ω : Type*}

/-- The average `n⁻¹ ∑_{k<n} f (φᵏ x)`. -/
noncomputable def bav (φ : Ω → Ω) (n : ℕ) (f : Ω → ℝ) (x : Ω) : ℝ :=
  (n : ℝ)⁻¹ * ∑ k ∈ Finset.range n, f (φ^[k] x)

/-- The sum of `Λ (ψʲ φⁱ x)` over `i < ⌊S⌋` and `j < ⌊T⌋`. -/
noncomputable def orbitSum (φ ψ : Ω → Ω) (Λ : Ω → ℝ) (T : ℝ × ℝ) (x : Ω) : ℝ :=
  ∑ i ∈ Finset.range ⌊T.1⌋₊, ∑ j ∈ Finset.range ⌊T.2⌋₊, Λ (ψ^[j] (φ^[i] x))

lemma orbitSum_eq (φ ψ : Ω → Ω) (Λ : Ω → ℝ) {T : ℝ × ℝ} (h1 : 1 ≤ T.1) (h2 : 1 ≤ T.2) (x : Ω) :
    orbitSum φ ψ Λ T x = ⌊T.1⌋₊ * ⌊T.2⌋₊ * bav φ ⌊T.1⌋₊ (bav ψ ⌊T.2⌋₊ Λ) x := by
  have a1 : (⌊T.1⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h1).ne'
  have a2 : (⌊T.2⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h2).ne'
  simp only [orbitSum, bav, ← Finset.mul_sum]
  generalize ∑ i ∈ Finset.range ⌊T.1⌋₊, ∑ j ∈ Finset.range ⌊T.2⌋₊, Λ (ψ^[j] (φ^[i] x)) = S
  have i1 := mul_inv_cancel₀ a1
  have i2 := mul_inv_cancel₀ a2
  linear_combination -(S * (⌊T.2⌋₊ * (⌊T.2⌋₊ : ℝ)⁻¹)) * i1 - S * i2

end MathlibExt.KhesinClosed
