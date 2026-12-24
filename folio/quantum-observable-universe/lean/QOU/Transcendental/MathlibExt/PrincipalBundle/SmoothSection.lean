import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection.GroupSphere

/-!
# Smooth principal bundles

`IsSmoothPrincipalBundle IM IP I n π`: `π : P → M` is a principal bundle of class `C^n` whose group
is the Lie group `G`.

* `exists_smooth_section`: over a σ-compact Hausdorff finite-dimensional manifold, a `C^n` principal
  bundle with a continuous global section has a `C^n` global section. The group is any Lie group
  without boundary, also of infinite dimension;
* `exists_diffeomorph`: a `C^n` section `s` gives the `C^n` trivialisation `(x, g) ↦ g • s x`;
* `smooth_trivial_of_group_sphere`: if `M` is homeomorphic to `ℙ¹(ℂ)` and `G` is homeomorphic to the
  unit sphere of a real vector space of dimension greater than `2`, then every `C^n` principal
  `G`-bundle over `M` is trivial, by a `C^n` diffeomorphism.

The steps are in `PrincipalBundle/SmoothSection/`, one analytic statement to a file.

Archimedean step: T3 smooth_section_and_trivialisation
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Filter Manifold
open scoped ContDiff

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

/-- **`prop:principal-bundle-smooth-section`.** Let `π : P → M` be a principal bundle of class `C^n`
over a smooth σ-compact Hausdorff finite-dimensional manifold, for a Lie group `G` without boundary.

1. If `π` has a continuous global section, it has a `C^n` global section.
2. A `C^n` global section `s` gives a `C^n` diffeomorphism `(x, g) ↦ g • s x` over `M`. -/
theorem smooth_section_and_trivialisation [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M]
    [SigmaCompactSpace M] [I.Boundaryless] [LieGroup I n G] {π : P → M}
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) :
    ((∃ s : M → P, Continuous s ∧ ∀ x, π (s x) = x) →
      ∃ s : M → P, ContMDiff IM IP n s ∧ ∀ x, π (s x) = x) ∧
    ∀ s : M → P, ContMDiff IM IP n s → (∀ x, π (s x) = x) →
      ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 :=
  ⟨fun ⟨_, hs, hs'⟩ => hπ.exists_smooth_section hs hs', fun _ hs hs' => hπ.exists_diffeomorph hs hs'⟩

end PrincipalBundle
