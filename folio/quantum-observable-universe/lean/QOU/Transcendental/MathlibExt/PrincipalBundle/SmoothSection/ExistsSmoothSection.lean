import QOU.Transcendental.MathlibExt.PrincipalBundle.Smoothing
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection.IsPrincipalBundle

/-!
# A smooth principal bundle with a continuous section has a smooth one

Archimedean step: T3 IsSmoothPrincipalBundle.exists_smooth_section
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

/-- **A smooth principal bundle with a continuous section has a smooth one.** -/
theorem exists_smooth_section [FiniteDimensional ℝ EM] [IsManifold IM ∞ M] [T2Space M]
    [SigmaCompactSpace M] [I.Boundaryless] [LieGroup I n G]
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π)
    {s : M → P} (hs : Continuous s) (hs' : ∀ x, π (s x) = x) :
    ∃ s' : M → P, ContMDiff IM IP n s' ∧ ∀ x, π (s' x) = x := by
  have hS : LieSmoothing.Twisted IM I n
      fun (g : M → G) x => ContMDiffAt IM IP n (fun y => g y • s y) x := by
    intro x₀
    obtain ⟨U, hU, hx, σ, κ, sσ, -, sκ, hκ⟩ := hπ.local_triv x₀
    refine ⟨U, hU, hx, fun y => κ (s y), sκ.continuousOn.comp hs.continuousOn
      fun y hy => by rwa [mem_preimage, hs'], fun g x hxU => ⟨fun h => ?_, fun h => ?_⟩⟩
    · have h1 : π (g x • s x) ∈ U := by rwa [hπ.proj_smul, hs']
      refine (ContMDiffAt.comp x (sκ.contMDiffAt
        ((hU.preimage hπ.contMDiff_proj.continuous).mem_nhds h1)) h).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      exact (FreeActionSection.coord_smul hπ.free hπ.proj_smul hκ (by rwa [hs']) (g y)).symm
    · refine (ContMDiffAt.comp x (hπ.contMDiff_smul.contMDiffAt)
        (h.prodMk (sσ.contMDiffAt (hU.mem_nhds hxU)))).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hxU] with y hy
      have := hκ (s y) (by rwa [mem_preimage, hs'])
      rw [hs'] at this
      simp only [Function.comp_apply, mul_smul, this]
  obtain ⟨g, -, hg⟩ := LieSmoothing.exists_twisted (topologicalGroup_of_lieGroup I n) hS
  exact ⟨fun y => g y • s y, hg, fun x => by rw [hπ.proj_smul, hs']⟩

end IsSmoothPrincipalBundle

end PrincipalBundle
