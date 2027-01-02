import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.HomothetyInChart

/-!
# Local homotheties compose

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.comp`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M P : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M] [TopologicalSpace P] [ChartedSpace E6 P]

/-- Local homotheties compose. -/
theorem IsNKHomothetyNear.comp {SN : NKStructure N} {SM : NKStructure M} {SP : NKStructure P}
    {c s c' s' : ℝ} {f : N → M} {g : M → P} {y : N} (hg : IsNKHomothetyNear SM SP c' s' g (f y))
    (hf : IsNKHomothetyNear SN SM c s f y) :
    IsNKHomothetyNear SN SP (c' * c) (s' * s) (g ∘ f) y := by
  filter_upwards [hf, hf.self_of_nhds.1.continuousAt.eventually hg] with z ⟨h1, h2, h3⟩ ⟨k1, k2, k3⟩
  have h4 := mfderiv_comp z (k1.mdifferentiableAt (by simp)) (h1.mdifferentiableAt (by simp))
  refine ⟨k1.comp z h1, fun v w => ?_, fun v => ?_⟩
  · rw [h4, mul_assoc, ← h2 v w]
    exact k2 _ _
  · have e1 := k3 (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z v)
    have e2 := congrArg (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) g (f z)) (h3 v)
    rw [h4]
    refine (e2.trans (map_smul _ s _)).trans ?_
    have key : ∀ X : E6, s • s' • X = (s' * s) • X := fun X => by rw [smul_smul, mul_comm]
    exact (congrArg (fun a : E6 => s • a) e1).trans (key _)

end QOU.Eightfold.ButruilleNK
