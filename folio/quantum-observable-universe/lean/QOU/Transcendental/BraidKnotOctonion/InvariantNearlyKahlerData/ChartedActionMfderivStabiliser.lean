import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData.ChartedActionMfderivSec

/-!
# The data of an invariant nearly Kähler structure, step 3 of 6: `ChartedAction.mfderiv_stabiliser`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.ChartedAction.mfderiv_stabiliser`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

/-- The differential at the base point of an element of the stabiliser. -/
theorem ChartedAction.mfderiv_stabiliser (C : ChartedAction G M) {h : G} (hh : h • C.o = C.o) :
    (C.sec C.base * h * (C.sec C.base)⁻¹) • C.base = C.base ∧
    mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6)
      (fun y : C.Space => (C.sec C.base * h * (C.sec C.base)⁻¹) • y) C.base =
        fderiv ℝ (C.move h) 0 := by
  have h1 : (C.sec C.base * h * (C.sec C.base)⁻¹) • C.base = C.base := by
    rw [mul_smul, C.sec_inv_smul, mul_smul]
    exact (congrArg (C.sec C.base • ·) hh).trans (C.sec_smul C.base)
  refine ⟨h1, ?_⟩
  rw [(C.hasMFDerivAt_smul _ _).mfderiv, h1]
  congr 2
  group

end QOU.Eightfold.ButruilleNK
