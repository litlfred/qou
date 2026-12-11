import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.ClassicalLogBindingOfTrivialFree

/-!
# `ClassicalLogBindingCycleCount`, step 3 of 9: `classicalLogBinding_le_ceiling`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T3 classicalLogBinding_le_ceiling
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **3a. The classical ceiling.** On `n = k·A` strands, with a classically trivial free word
and `E₀ ≥ 0`, `B_cl ≤ E₀ · log 2 · (k A − 1)`. -/
theorem classicalLogBinding_le_ceiling [Nonempty α] {E₀ : ℝ} (hE : 0 ≤ E₀) {k A : ℕ}
    (hn : Fintype.card α = k * A) (σAtom : Perm α) :
    classicalLogBinding E₀ 1 σAtom ≤ E₀ * Real.log 2 * ((k * A : ℕ) - 1 : ℝ) := by
  rw [classicalLogBinding_of_trivial_free]
  have hd := orbitDefect_le_card_sub_one σAtom
  rw [hn] at hd
  have hd' : (orbitDefect σAtom : ℝ) ≤ ((k * A : ℕ) : ℝ) - 1 := by
    have : ((orbitDefect σAtom + 1 : ℕ) : ℝ) ≤ ((k * A : ℕ) : ℝ) := by exact_mod_cast hd
    push_cast at this ⊢
    linarith
  have hl : 0 ≤ E₀ * Real.log 2 := mul_nonneg hE (Real.log_nonneg (by norm_num))
  exact mul_le_mul_of_nonneg_left hd' hl

end QOU.MassTheory.ClassicalLogBindingCycleCount
