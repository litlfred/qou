import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.LieGroup
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection

/-!
# Smooth principal `SU(2)`-bundles over the sphere are trivial

Archimedean step: T3 SU2Sphere.smooth_trivial
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **Every smooth principal `SU(2)`-bundle over a smooth surface homeomorphic to `ℙ¹(ℂ)` is
smoothly trivial.** -/
theorem smooth_trivial {EM HM M EP HP P : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [FiniteDimensional ℝ EM] [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM}
    [TopologicalSpace M] [ChartedSpace HM M] [IsManifold IM ∞ M] [NormedAddCommGroup EP]
    [NormedSpace ℝ EP] [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P]
    [ChartedSpace HP P] [MulAction SU₂ P] {π : P → M}
    (hπ : PrincipalBundle.IsSmoothPrincipalBundle (G := SU₂) IM IP (𝓡 3) ⊤ π)
    (e : M ≃ₜ OnePoint ℂ) :
    ∃ s : M → P, ContMDiff IM IP ∞ s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : (M × SU₂) ≃ₘ⟮IM.prod (𝓡 3), IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧
        ∀ z, π (Φ z) = z.1 := by
  haveI : LieGroup (𝓡 3) ((⊤ : ℕ∞) : WithTop ℕ∞) SU₂ := lieGroup
  exact hπ.smooth_trivial_of_group_sphere (by rw [finrank_c2]; norm_num) homeo e

end SU2Sphere
