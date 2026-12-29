import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData.InvariantG

/-!
# The data of an invariant nearly Kähler structure, step 5 of 6: `invariant_J`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahlerData`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.invariant_J`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}

variable {S : NKStructure C.Space} (hS : ∀ h : G, IsNKMap S S fun y : C.Space => h • y)

include hS in
theorem invariant_J (x : C.Space) (v : E6) : S.J x v = S.J C.base v := by
  have h := (hS (C.sec x * (C.sec C.base)⁻¹)).2.2 C.base v
  rw [C.mfderiv_sec x] at h
  beta_reduce at h
  have h1 : (C.sec x * (C.sec C.base)⁻¹) • C.base = x := by
    rw [mul_smul, C.sec_inv_smul, C.sec_smul]
  rw [h1] at h
  exact h.symm

end QOU.Eightfold.ButruilleNK
