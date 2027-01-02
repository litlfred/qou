import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData.ChartedActionMfderivStabiliser

/-!
# The data of an invariant nearly Kähler structure, step 4 of 6: `invariant_g`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.invariant_g`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

variable {S : NKStructure C.Space} (hS : ∀ h : G, IsNKMap S S fun y : C.Space => h • y)

include hS in
theorem invariant_g (x : C.Space) (v w : E6) : S.g x v w = S.g C.base v w := by
  have h := (hS (C.sec x * (C.sec C.base)⁻¹)).2.1 C.base v w
  rw [C.mfderiv_sec x] at h
  beta_reduce at h
  have h1 : (C.sec x * (C.sec C.base)⁻¹) • C.base = x := by
    rw [mul_smul, C.sec_inv_smul, C.sec_smul]
  rw [h1] at h
  exact h

end QOU.Eightfold.ButruilleNK
