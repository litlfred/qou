import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.HasMFDerivAtSmul

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 14 of 30: `contMDiff_smul`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.contMDiff_smul`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace ChartedAction

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] (C : ChartedAction G M)

theorem contMDiff_smul (h : G) :
    ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ fun y : C.Space => h • y := fun x => by
  have h0 : ((C.sec (h • x))⁻¹ * h * C.sec x) • C.base = C.base := by
    rw [mul_smul, sec_smul, mul_smul, sec_inv_smul]
  have h1 : ((C.sec (h • x))⁻¹ * h * C.sec x) • C.φ.symm 0 ∈ C.φ.source := by
    rw [symm_zero]
    exact (h0 : _ = C.o) ▸ C.mem
  rw [contMDiffAt_iff]
  refine ⟨(C.cont h).continuousAt, ?_⟩
  have e0 : extChartAt 𝓘(ℝ, E6) x x = 0 := C.chartAt_self x
  rw [e0]
  refine ((C.contDiffAt_move C.zero_mem h1).congr_of_eventuallyEq
    (Eventually.of_forall fun v => ?_)).contDiffWithinAt
  change C.φ ((C.sec (h • x))⁻¹ • h • ((chartAt E6 x).symm v)) =
    C.φ (((C.sec (h • x))⁻¹ * h * C.sec x) • C.φ.symm v)
  rw [chartAt_symm_apply, mul_smul, mul_smul]
  rfl

end ChartedAction

end QOU.Eightfold.ButruilleNK
