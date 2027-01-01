import Mathlib.Analysis.Normed.Module.FiniteDimension
import QOU.Transcendental.MathlibExt.InvariantFrames.FrameBound
import QOU.Transcendental.MathlibExt.InvariantFrames.LimitFrame
import QOU.Transcendental.MathlibExt.InvariantFrames.RightTranslate

/-!
# Near points have near frames with the same invariants

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. A local automorphism from `y₀`
to `y` moves a frame at `y₀` to a frame at `y` with the same invariants. For `y → y₀` a subsequence
of these frames converges, since they are isometric to the first one. The change of the frame that
moves the limit to the first frame keeps the invariants.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_near_frame`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **Near points have near frames with the same invariants.** -/
theorem Geometry.exists_near_frame [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {u₀ : E × (E →L[ℝ] E)}
    (h₀ : u₀ ∈ frames T) {A : Set (E × (E →L[ℝ] E))} (hA : A ∈ 𝓝 u₀) :
    ∀ᶠ y in 𝓝 u₀.1, ∃ e, (y, e) ∈ A ∧ ∀ φ ∈ invariants T g J, φ (y, e) = φ u₀ := by
  haveI := FiniteDimensional.complete ℝ E
  haveI := FiniteDimensional.proper ℝ (E →L[ℝ] E)
  have op := G.frameField_smooth.1
  have hT : ∀ᶠ y in 𝓝 u₀.1, y ∈ T := G.isOpen.mem_nhds h₀.1
  obtain ⟨C, hC⟩ := G.exists_frame_bound h₀.1 u₀.2
  -- the moved frames
  have mv (y) (hy : y ∈ T) : ∃ e : E →L[ℝ] E, (y, e) ∈ frames T ∧
      (∀ φ ∈ invariants T g J, φ (y, e) = φ u₀) ∧
        ∀ v w, g y (e v) (e w) = g u₀.1 (u₀.2 v) (u₀.2 w) := by
    obtain ⟨σ, h1, rfl⟩ := hom _ h₀.1 y hy
    exact ⟨(fderiv ℝ σ u₀.1).comp u₀.2, (h1.lift G h₀.2).1, fun φ hφ => hφ.2 σ u₀ h1 h₀.2,
      fun v w => h1.self_of_nhds.2.2.2.1 _ _⟩
  choose! e he1 he2 he3 using mv
  by_contra hcon
  rw [not_eventually] at hcon
  let S : Set E := {y | ¬∃ e, (y, e) ∈ A ∧ ∀ φ ∈ invariants T g J, φ (y, e) = φ u₀}
  haveI nb : (𝓝 u₀.1 ⊓ 𝓟 S).NeBot := frequently_mem_iff_neBot.mp hcon
  let U := Ultrafilter.of (𝓝 u₀.1 ⊓ 𝓟 S)
  have hU : (U : Filter E) ≤ 𝓝 u₀.1 := (Ultrafilter.of_le (𝓝 u₀.1 ⊓ 𝓟 S)).trans inf_le_left
  have hUP : ∀ᶠ y in (U : Filter E), y ∈ S :=
    le_principal_iff.mp ((Ultrafilter.of_le (𝓝 u₀.1 ⊓ 𝓟 S)).trans inf_le_right)
  have hbd : ∀ᶠ y in (U : Filter E), e y ∈ Metric.closedBall (0 : E →L[ℝ] E) C := by
    filter_upwards [hU hC, hU hT] with y k1 k2
    exact mem_closedBall_zero_iff.mpr (k1 _ (he3 y k2))
  obtain ⟨e', -, he'⟩ := (isCompact_closedBall (0 : E →L[ℝ] E) C).ultrafilter_le_nhds (U.map e)
    (le_principal_iff.mpr hbd)
  have te : Tendsto e U (𝓝 e') := he'
  have tu : Tendsto (fun y => (y, e y)) U (𝓝 (u₀.1, e')) :=
    (show Tendsto (fun y => y) (U : Filter E) (𝓝 u₀.1) from hU).prodMk_nhds te
  -- the limit is a frame with the same invariants
  obtain ⟨-, k, hk'⟩ := G.limit_frame h₀.1 (y := fun y => y) hU h₀.2 te (by
    filter_upwards [hU hT] with y k2 using he3 y k2)
  have hk (v) : k v = e' v := DFunLike.congr_fun hk' v
  have h' : (u₀.1, e') ∈ frames T := ⟨h₀.1, k, hk'⟩
  obtain ⟨e₀, he₀⟩ := h₀.2
  have inv' : ∀ φ ∈ invariants T g J, φ (u₀.1, e') = φ u₀ := fun φ hφ => by
    have h1 := (hφ.1.contDiffAt (op.mem_nhds h')).continuousAt.tendsto.comp tu
    refine tendsto_nhds_unique (h1.congr' ?_) tendsto_const_nhds
    filter_upwards [hU hT] with y k2 using he2 y k2 φ hφ
  -- the change of the frame
  let h : E ≃L[ℝ] E := e₀.trans k.symm
  have hu : translate (h : E →L[ℝ] E) (u₀.1, e') = u₀ := by
    refine Prod.ext rfl (ContinuousLinearMap.ext fun v => ?_)
    change e' (k.symm (e₀ v)) = u₀.2 v
    rw [← hk, k.apply_symm_apply, ← he₀]; rfl
  have ct : Tendsto (fun y => translate (h : E →L[ℝ] E) (y, e y)) U (𝓝 u₀) := by
    have h1 : Continuous (translate (h : E →L[ℝ] E)) :=
      continuous_fst.prodMk (continuous_snd.clm_comp continuous_const)
    have h2 := (h1.tendsto (u₀.1, e')).comp tu
    rwa [hu] at h2
  have hA' := ct.eventually hA
  have hT' : ∀ᶠ y in (U : Filter E), y ∈ T := hU hT
  obtain ⟨y, h1, h2, h3⟩ := (hA'.and (hT'.and hUP)).exists
  refine h3 ⟨(e y).comp (h : E →L[ℝ] E), h1, fun φ hφ => ?_⟩
  have h4 := (G.mem_stab_mul h).1 φ hφ
  have h5 : φ (translate h (y, e y)) = φ (translate h u₀) := he2 y h2 _ h4
  have h6 : φ (translate h (u₀.1, e')) = φ (translate h u₀) := inv' _ h4
  rw [hu] at h6
  exact h5.trans h6.symm

end MathlibExt.InvariantFrames
