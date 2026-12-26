import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection.ExistsDiffeomorph
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection.ExistsSmoothSection
import QOU.Transcendental.MathlibExt.PrincipalBundle.SphereGroup

/-!
# Smooth principal bundles over the 2-sphere whose group is a sphere

Archimedean step: T3 IsSmoothPrincipalBundle.smooth_trivial_of_group_sphere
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

namespace IsSmoothPrincipalBundle

variable {π : P → M}

/-- **A smooth principal bundle over the 2-sphere whose group is a sphere of dimension at least `2`
is smoothly trivial.** -/
theorem smooth_trivial_of_group_sphere [FiniteDimensional ℝ EM] [IsManifold IM ∞ M]
    [I.Boundaryless] [LieGroup I n G]
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) {F : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F] (hF : 2 < Module.finrank ℝ F)
    (h : G ≃ₜ Metric.sphere (0 : F) 1) (e : M ≃ₜ OnePoint ℂ) :
    ∃ s : M → P, ContMDiff IM IP n s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  haveI : IsTopologicalGroup G := topologicalGroup_of_lieGroup I n
  haveI : T2Space M := e.symm.t2Space
  haveI : CompactSpace M := e.symm.compactSpace
  haveI : ContinuousSMul G P := ⟨hπ.contMDiff_smul.continuous⟩
  have hb := hπ.isPrincipalBundle
  have he : IsPrincipalBundle G (e ∘ π) :=
    { continuous_proj := e.continuous.comp hb.continuous_proj
      proj_smul := fun g p => congrArg e (hb.proj_smul g p)
      free := hb.free
      translation := by
        obtain ⟨τ, cτ, hτ⟩ := hb.translation
        exact ⟨τ, cτ.mono fun z hz => e.injective hz, fun z hz => hτ z (e.injective hz)⟩
      local_section := fun x => by
        obtain ⟨U, hU, σ, cσ, hσ⟩ := hb.local_section (e.symm x)
        refine ⟨e.symm ⁻¹' U, e.symm.continuous.continuousAt.preimage_mem_nhds hU, σ ∘ e.symm,
          cσ.comp e.symm.continuous.continuousOn fun _ hy => hy, fun y hy => ?_⟩
        simp [hσ _ hy] }
  obtain ⟨s, cs, hs, -⟩ := trivial_of_group_sphere hF h he
  obtain ⟨s', ss', hs'⟩ := hπ.exists_smooth_section (cs.comp e.continuous)
    fun x => e.injective (hs (e x))
  exact ⟨s', ss', hs', hπ.exists_diffeomorph ss' hs'⟩

end IsSmoothPrincipalBundle

end PrincipalBundle
