import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# To be a local homothety near a point depends only on the germ

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.congr`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- To be a local homothety near a point depends only on the germ. -/
theorem IsNKHomothetyNear.congr {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} {f f' : N → M}
    {y : N} (hf : IsNKHomothetyNear SN SM c s f y) (h : f =ᶠ[𝓝 y] f') :
    IsNKHomothetyNear SN SM c s f' y := by
  filter_upwards [hf, h.eventually_nhds] with z ⟨h1, h2, h3⟩ h4
  have h5 : f z = f' z := h4.self_of_nhds
  have h6 : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f' z = mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z :=
    Filter.EventuallyEq.mfderiv_eq (EventuallyEq.symm h4)
  refine ⟨h1.congr_of_eventuallyEq (EventuallyEq.symm h4), fun v w => ?_, fun v => ?_⟩
  · rw [h6, ← h5]; exact h2 v w
  · rw [h6, ← h5]; exact h3 v

end QOU.Eightfold.ButruilleNK
