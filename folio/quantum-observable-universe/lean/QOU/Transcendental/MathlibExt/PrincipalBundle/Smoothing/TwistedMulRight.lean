import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing.Twisted

/-!
# A smoothness condition may be shifted by a continuous map

Archimedean step: T3 Twisted.mul_right
-/

set_option autoImplicit false

namespace LieSmoothing

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  [IsManifold IM ∞ M] [T2Space M]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [I.Boundaryless] [TopologicalSpace G] [ChartedSpace H G] [Group G]
  {n : ℕ∞} [LieGroup I n G]

omit [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M] [I.Boundaryless]
  [LieGroup I n G] in
theorem Twisted.mul_right (hG : IsTopologicalGroup G) {S : (M → G) → M → Prop}
    (hS : Twisted IM I n S) {u : M → G} (hu : Continuous u) :
    Twisted IM I n fun g => S (g * u) := by
  intro x₀
  obtain ⟨V, hV, hx, k, ck, hk⟩ := hS x₀
  refine ⟨V, hV, hx, u * k, hu.continuousOn.mul ck, fun g x hxV => ?_⟩
  change S (g * u) x ↔ _
  rw [hk _ x hxV]
  simp only [Pi.mul_apply, mul_assoc]

end LieSmoothing
