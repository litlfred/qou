import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.ClassicalB3Quantised

/-!
# `ClassicalLogBindingCycleCount`, step 8 of 9: `classicalB3_nonpos_of_product`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T3 classicalB3_nonpos_of_product
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **4b. A product-assembled three-body atom has `b₃ ≤ 0` classically.** If the atom's
permutation is the product of the three pair-bond permutations, subadditivity forces the
merge count of the whole to be at most the sum of the parts. -/
theorem classicalB3_nonpos_of_product {E₀ : ℝ} (hE : 0 ≤ E₀) (π₁₂ π₁₃ π₂₃ : Perm α) :
    classicalB3 E₀ (π₁₂ * π₁₃ * π₂₃) π₁₂ π₁₃ π₂₃ ≤ 0 := by
  rw [classicalB3_quantised]
  have h1 := orbitDefect_mul_le (π₁₂ * π₁₃) π₂₃
  have h2 := orbitDefect_mul_le π₁₂ π₁₃
  have hint : ((orbitDefect (π₁₂ * π₁₃ * π₂₃) : ℤ) - orbitDefect π₁₂ - orbitDefect π₁₃
      - orbitDefect π₂₃ : ℤ) ≤ 0 := by omega
  have hl : 0 ≤ E₀ * Real.log 2 := mul_nonneg hE (Real.log_nonneg (by norm_num))
  have : (((orbitDefect (π₁₂ * π₁₃ * π₂₃) : ℤ) - orbitDefect π₁₂ - orbitDefect π₁₃
      - orbitDefect π₂₃ : ℤ) : ℝ) ≤ 0 := by exact_mod_cast hint
  exact mul_nonpos_of_nonneg_of_nonpos hl this

/-- **Anti-vacuity for 4b.** Subadditivity is not equality: on three points the product of
two different transpositions merges two components, the same as the sum, but the product of a
transposition with itself merges none, against a sum of two. So the bound is strict on some
inputs and tight on others. -/
example : orbitDefect (swap (0 : Fin 3) 1 * swap 0 1) = 0 ∧
    orbitDefect (swap (0 : Fin 3) 1) = 1 := by decide

example : orbitDefect (swap (0 : Fin 3) 1 * swap 1 2) = 2 := by decide

/-! ## The γγ words at `q = 1` -/

end QOU.MassTheory.ClassicalLogBindingCycleCount
