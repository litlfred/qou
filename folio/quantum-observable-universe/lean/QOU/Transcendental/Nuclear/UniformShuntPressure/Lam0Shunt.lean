import QOU.Transcendental.Nuclear.UniformShuntPressure.ShuntRayleighSetEq
import QOU.Transcendental.Nuclear.PressureRadiusGrowth
import QOU.Core.UniformShuntPressure

/-!
# `UniformShuntPressure`, step 3 of 4: `lam0_shunt`

Split from `QOU.Transcendental.Nuclear.UniformShuntPressure` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lam0_shunt
-/

set_option linter.unusedSectionVars false


namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth
variable {V : Type*} [Fintype V] [DecidableEq V]


/-- The lowest grounded mode of the shunted network is `λ₀ + c`. -/
theorem lam0_shunt (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (c : ℝ) {S : Finset V}
    (hS : S.Nonempty) : sInf (shuntRayleighSet w c S) = lam0 w S + c := by
  rw [shuntRayleighSet_eq]
  have hne : (rayleighSet w S).Nonempty := ⟨_, mem_rayleighSet_ind w hS⟩
  have hbdd := bddBelow_rayleighSet w hw S
  unfold lam0
  exact ((OrderIso.addRight c).map_csInf' hne hbdd).symm


end QOU.Nuclear.UniformShuntPressure
