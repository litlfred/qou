import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ContDiffAtMove

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 12 of 30: `hasMFDerivAt_symm`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.hasMFDerivAt_symm`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

/-- The differential of the inverse chart at `x`. -/
theorem hasMFDerivAt_symm (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) :
    HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x).symm u
      (fderiv ℝ (C.move ((C.sec ((chartAt E6 x).symm u))⁻¹ * C.sec x)) u) := by
  set y := (chartAt E6 x).symm u with hy
  have hy' : C.sec x • (C.φ.symm u : C.Space) = y := (C.chartAt_symm_apply x u).symm
  have h1 : ((C.sec y)⁻¹ * C.sec x) • C.φ.symm u ∈ C.φ.source := by
    have : ((C.sec y)⁻¹ * C.sec x) • (C.φ.symm u : C.Space) = C.base := by
      rw [mul_smul, hy']; erw [sec_inv_smul]
    exact this ▸ C.mem
  refine ⟨((chartAt E6 x).continuousAt_symm (by rw [chartAt_target]; exact hu)), ?_⟩
  have h2 := ((C.contDiffAt_move hu h1).differentiableAt (by simp)).hasFDerivAt
  refine (h2.congr_of_eventuallyEq (Eventually.of_forall fun v => ?_)).hasFDerivWithinAt
  change C.φ ((C.sec y)⁻¹ • ((chartAt E6 x).symm v)) = C.φ (((C.sec y)⁻¹ * C.sec x) • C.φ.symm v)
  rw [chartAt_symm_apply, mul_smul]
  rfl

end ChartedAction

end QOU.Eightfold.ButruilleNK
