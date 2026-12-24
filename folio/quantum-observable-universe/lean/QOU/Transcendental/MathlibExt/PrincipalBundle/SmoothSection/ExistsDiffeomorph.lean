import Mathlib.Geometry.Manifold.Diffeomorph
import QOU.Transcendental.MathlibExt.PrincipalBundle.SmoothSection.IsPrincipalBundle

/-!
# A smooth section trivialises a principal bundle smoothly

Archimedean step: T3 IsSmoothPrincipalBundle.exists_diffeomorph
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

/-- **A smooth section trivialises the bundle smoothly.** -/
theorem exists_diffeomorph [LieGroup I n G]
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π)
    {s : M → P} (hs : ContMDiff IM IP n s) (hs' : ∀ x, π (s x) = x) :
    ∃ Φ : (M × G) ≃ₘ^n⟮IM.prod I, IP⟯ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  obtain ⟨τ, -, hτ⟩ := hπ.isPrincipalBundle.translation
  obtain ⟨e, he, he'⟩ := FreeActionSection.exists_equiv hπ.free hπ.proj_smul
    (fun p q h => ⟨τ (p, q), hτ (p, q) h⟩) hs'
  set t : P → G := fun p => (e.symm p).2
  have ht : ∀ p, t p • s (π p) = p := fun p => by
    rw [← he' p, ← he]; exact e.apply_symm_apply p
  have st : ContMDiff IP I n t := fun p => by
    obtain ⟨U, hU, hx, σ, κ, -, -, sκ, hκ⟩ := hπ.local_triv (π p)
    have hUo : IsOpen (π ⁻¹' U) := hU.preimage hπ.contMDiff_proj.continuous
    have h1 : s (π p) ∈ π ⁻¹' U := by rwa [mem_preimage, hs']
    have a : ContMDiffAt IP I n κ p := sκ.contMDiffAt (hUo.mem_nhds hx)
    have b : ContMDiffAt IP I n (fun q => κ (s (π q))) p :=
      ContMDiffAt.comp p (sκ.contMDiffAt (hUo.mem_nhds h1)) (hs.comp hπ.contMDiff_proj).contMDiffAt
    refine (a.mul b.inv).congr_of_eventuallyEq ?_
    filter_upwards [hUo.mem_nhds hx] with q hq
    have := FreeActionSection.coord_smul hπ.free hπ.proj_smul hκ (p := s (π q)) (by rwa [hs']) (t q)
    rw [ht] at this
    simp only [Pi.mul_apply, this, mul_inv_cancel_right]
  refine ⟨⟨e, ?_, ?_⟩, he, fun z => ?_⟩
  · exact (hπ.contMDiff_smul.comp (contMDiff_snd.prodMk (hs.comp contMDiff_fst))).congr
      fun z => he z.1 z.2
  · exact (hπ.contMDiff_proj.prodMk st).congr fun p => Prod.ext (he' p) rfl
  · exact (congrArg π (he z.1 z.2)).trans ((hπ.proj_smul _ _).trans (hs' _))

end IsSmoothPrincipalBundle

end PrincipalBundle
