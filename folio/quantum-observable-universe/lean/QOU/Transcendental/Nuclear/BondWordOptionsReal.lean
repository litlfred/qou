import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# Archimedean `Real.log` & `classicalLogBinding` wrappers for `BondWordOptions`

Archimedean step: T3 `interface_letter_classical_drop`. The remaining 6 statement(s) of this file are one per module in the `BondWordOptionsReal/` chain; import `QOU.Transcendental.Nuclear.BondWordOptionsReal.BondB10ClassicalDrop` for all of them.

-/

namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount

/-- Classical (Schur–Weyl) trace of a transposition on two strands over `ℝ`. -/
theorem classicalTrace_transposition :
    classicalTrace (swap (0 : Fin 2) 1) = 1 / 2 := by
  unfold classicalTrace
  have : orbitCount (swap (0 : Fin 2) 1) = 1 := by decide
  rw [this]; norm_num

/-- Each interface letter's classical log drop is `log 2 = log 2 · (Cayley length 1)`. -/
theorem interface_letter_classical_drop :
    classicalLogBinding 1 1 (swap (0 : Fin 2) 1) = Real.log 2 := by
  rw [classicalLogBinding_of_trivial_free, orbitDefect_swap (by decide)]
  simp

/-- Classical trace over `ℝ` of the `B10` deuteron permutation is `1/4`. -/
theorem classicalTrace_bondB10 :
    classicalTrace (bondB10 * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) = 1 / 4 ∧
    classicalTrace (bondB10rev * QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron) = 1 / 4 := by
  have heq : QOU.MassTheory.ClassicalLogBindingCycleCount.freeDeuteron =
      QOU.Nuclear.BondWordOptions.freeDeuteron := rfl
  rw [heq]
  unfold classicalTrace
  have h1 : orbitCount (bondB10 * QOU.Nuclear.BondWordOptions.freeDeuteron) = 4 := by
    simp [orbitCount, bondB10_merges_two.1]
  have h2 : orbitCount (bondB10rev * QOU.Nuclear.BondWordOptions.freeDeuteron) = 4 := by
    simp [orbitCount, bondB10_merges_two.2]
  rw [h1, h2]; norm_num


end QOU.Nuclear.BondWordOptions
