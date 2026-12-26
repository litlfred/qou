import MathlibExt.AlternatingMapShift
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MathlibExt.ConeNormalisation
import QOU.Transcendental.MathlibExt.ConeGrowth

/-!
# Invariant forms on the cone without a component along the scalars, step 1 of 11: `mem_invariants_iff_pullAct`

The overview is in `QOU.Transcendental.MathlibExt.BasicForms`.

Archimedean step: T3 `HermitianSquares.mem_invariants_iff_pullAct`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms Poincare
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- A form is invariant if and only if it is equal to its pullbacks. -/
theorem mem_invariants_iff_pullAct {η : smoothForms F (cone A) n} :
    η ∈ ((action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n).invariants ↔
      ∀ g : Aˣ, HomogeneousFunction.pullAct g η = η := by
  have h₁ (g : Aˣ) : HomogeneousFunction.pullAct g η =
      (action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n g⁻¹ η := ext fun a ha => by
    refine (pull_apply _ _ _ ha).trans
      (Eq.trans ?_ ((action A).formsρ_apply (1 : Aˣ →* (F →L[ℝ] F)) g⁻¹ η ha).symm)
    simp only [inv_inv]
    rfl
  exact ⟨fun h g => (h₁ g).trans (h g⁻¹), fun h g => by
    have h₂ := h₁ g⁻¹
    rw [inv_inv] at h₂
    exact h₂.symm.trans (h g⁻¹)⟩

end MathlibExt.HermitianSquares
