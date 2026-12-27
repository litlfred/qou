import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.SmoothTrivial
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.Trivial

/-!
# `SU(2)` is a Lie group and a 3-sphere

* `SU2Sphere.homeo`: the first row is a homeomorphism from `SU(2)` to the unit sphere of `ℂ²`;
* `SU2Sphere.lieGroup`: with the smooth structure of that sphere, `SU(2)` is a Lie group;
* `SU2Sphere.trivial`, `SU2Sphere.smooth_trivial`: every continuous principal `SU(2)`-bundle over
  `ℙ¹(ℂ)` is trivial, and every smooth one, over a smooth surface homeomorphic to `ℙ¹(ℂ)`, is
  smoothly trivial.

The steps are in `PrincipalBundle/SU2/`, one analytic statement to a file.

Archimedean step: T3 SU2Sphere.sphere_bundles_trivial
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **`prop:su2-bundle-sphere-trivial`.**

1. If a topological group is homeomorphic to the unit sphere of a real vector space of dimension
   greater than `2`, then every principal bundle for it over `ℙ¹(ℂ)` is trivial.
2. If a Lie group is homeomorphic to such a sphere, then every `C^n` principal bundle for it over a
   smooth manifold homeomorphic to `ℙ¹(ℂ)` is trivial, by a `C^n` diffeomorphism.
3. `SU(2)` is a Lie group, and it is homeomorphic to the unit sphere of `ℂ²`, which has real
   dimension `4`. -/
theorem sphere_bundles_trivial :
    (∀ (F G P : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F] [Group G]
      [TopologicalSpace G] [IsTopologicalGroup G] [TopologicalSpace P] [MulAction G P]
      [ContinuousSMul G P] (π : P → OnePoint ℂ), 2 < Module.finrank ℝ F →
      Nonempty (G ≃ₜ sphere (0 : F) 1) → PrincipalBundle.IsPrincipalBundle G π →
      ∃ s : OnePoint ℂ → P, Continuous s ∧ (∀ x, π (s x) = x) ∧
        ∃ Φ : OnePoint ℂ × G ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1) ∧
    (∀ (F EM HM M EP HP P E H G : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
      [FiniteDimensional ℝ F] [NormedAddCommGroup EM] [NormedSpace ℝ EM] [FiniteDimensional ℝ EM]
      [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M]
      [ChartedSpace HM M] [IsManifold IM ∞ M] [NormedAddCommGroup EP] [NormedSpace ℝ EP]
      [TopologicalSpace HP] (IP : ModelWithCorners ℝ EP HP) [TopologicalSpace P]
      [ChartedSpace HP P] [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
      (I : ModelWithCorners ℝ E H) [I.Boundaryless] [TopologicalSpace G] [ChartedSpace H G]
      [Group G] [MulAction G P] (n : ℕ∞) [LieGroup I n G] (π : P → M), 2 < Module.finrank ℝ F →
      Nonempty (G ≃ₜ sphere (0 : F) 1) → Nonempty (M ≃ₜ OnePoint ℂ) →
      PrincipalBundle.IsSmoothPrincipalBundle (G := G) IM IP I n π →
      ∃ s : M → P, ContMDiff IM IP n s ∧ (∀ x, π (s x) = x) ∧
        ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1) ∧
    LieGroup (𝓡 3) ∞ SU₂ ∧ Nonempty (SU₂ ≃ₜ sphere (0 : ℂ²) 1) ∧ Module.finrank ℝ ℂ² = 4 :=
  ⟨fun _ _ _ _ _ _ _ _ _ _ _ _ _ hF h hπ => PrincipalBundle.trivial_of_group_sphere hF h.some hπ,
    fun _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ hF h e hπ =>
      hπ.smooth_trivial_of_group_sphere hF h.some e.some,
    lieGroup, ⟨homeo⟩, finrank_c2⟩

end SU2Sphere
