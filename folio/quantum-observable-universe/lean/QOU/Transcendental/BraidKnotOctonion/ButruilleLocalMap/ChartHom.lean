import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.OfAut
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.InChart
import QOU.Transcendental.MathlibExt.InvariantFrames.ConnectionNatural

/-!
# A homogeneous nearly Kähler 6-manifold is locally homogeneous in a chart

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chart_homogeneous`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.InvariantFrames

/-- **A homogeneous nearly Kähler 6-manifold is locally homogeneous in each chart.** The local
automorphisms are germs with `fderiv` smooth near the point. -/
theorem chart_homogeneous {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]
    [IsManifold 𝓘(ℝ, E6) ∞ M] {S : NKStructure M}
    (hS : ∀ x y : M, ∃ φ : M ≃ₜ M, IsNKAut S φ ∧ φ x = y) (x : M) :
    ∀ y ∈ (chartAt E6 x).target, ∀ y' ∈ (chartAt E6 x).target, ∃ σ,
      IsLocalAut (chartAt E6 x).target (metricAt S x) (endoAt S x) σ y ∧ σ y = y' := by
  intro y hy y' hy'
  obtain ⟨φ, h1, h2⟩ := hS ((chartAt E6 x).symm y) ((chartAt E6 x).symm y')
  have hs' := (chartAt E6 x).map_target hy'
  have h3 := (isNKHomothetyNear_iff.mpr h1.1 _).in_chart ((chartAt E6 x).map_target hy)
    (by rw [h2]; exact hs')
  rw [(chartAt E6 x).right_inv hy] at h3
  refine ⟨inChart x x φ, h3.mono fun u h4 => ?_, ?_⟩
  · obtain ⟨k1, k2, k3, k4, k5, -⟩ := h4
    exact ⟨k1, (chartAt E6 x).map_source k2, k3, fun v w => (k4 v w).trans (one_mul _),
      fun v => (k5 v).trans (one_smul _ _)⟩
  · simp only [inChart, Function.comp_apply, h2, (chartAt E6 x).right_inv hy']

end QOU.Eightfold.ButruilleNK
