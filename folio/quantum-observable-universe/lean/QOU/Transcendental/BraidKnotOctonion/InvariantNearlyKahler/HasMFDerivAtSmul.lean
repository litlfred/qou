import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.HasMFDerivAtSymm

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 13 of 30: `hasMFDerivAt_smul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.hasMFDerivAt_smul`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

/-- The differential of the action of `h`. -/
theorem hasMFDerivAt_smul (h : G) (x : C.Space) :
    HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : C.Space => h • y) x
      (fderiv ℝ (C.move ((C.sec (h • x))⁻¹ * h * C.sec x)) 0) := by
  have h0 : ((C.sec (h • x))⁻¹ * h * C.sec x) • C.base = C.base := by
    rw [mul_smul, sec_smul, mul_smul, sec_inv_smul]
  have h1 : ((C.sec (h • x))⁻¹ * h * C.sec x) • C.φ.symm 0 ∈ C.φ.source := by
    rw [symm_zero]
    exact (h0 : _ = C.o) ▸ C.mem
  refine ⟨(C.cont h).continuousAt, ?_⟩
  have h2 := ((C.contDiffAt_move C.zero_mem h1).differentiableAt (by simp)).hasFDerivAt
  have e0 : extChartAt 𝓘(ℝ, E6) x x = 0 := C.chartAt_self x
  rw [e0]
  refine (h2.congr_of_eventuallyEq (Eventually.of_forall fun v => ?_)).hasFDerivWithinAt
  change C.φ ((C.sec (h • x))⁻¹ • h • ((chartAt E6 x).symm v)) =
    C.φ (((C.sec (h • x))⁻¹ * h * C.sec x) • C.φ.symm v)
  rw [chartAt_symm_apply, mul_smul, mul_smul]
  rfl

end ChartedAction

end QOU.Eightfold.ButruilleNK
