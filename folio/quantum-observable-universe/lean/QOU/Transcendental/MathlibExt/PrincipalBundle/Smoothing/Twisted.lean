import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-!
# Smoothness conditions on maps into a Lie group, and their locality

Archimedean step: T3 Twisted.congr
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

variable (IM I n) in
/-- A condition on a map `g : M → G` at a point which, near each point, says that `g · k` is `C^n`
for some continuous `k`. -/
def Twisted (S : (M → G) → M → Prop) : Prop :=
  ∀ x₀, ∃ V, IsOpen V ∧ x₀ ∈ V ∧ ∃ k : M → G, ContinuousOn k V ∧
    ∀ g x, x ∈ V → (S g x ↔ ContMDiffAt IM I n (fun y => g y * k y) x)

omit [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M] [I.Boundaryless]
  [LieGroup I n G] in
theorem Twisted.congr {S : (M → G) → M → Prop} (hS : Twisted IM I n S) {g g' : M → G} {x : M}
    (h : g' =ᶠ[𝓝 x] g) (hg : S g x) : S g' x := by
  obtain ⟨V, -, hx, k, -, hk⟩ := hS x
  exact (hk g' x hx).2 (((hk g x hx).1 hg).congr_of_eventuallyEq
    (h.mono fun y hy => by simp only [hy]))

end LieSmoothing
