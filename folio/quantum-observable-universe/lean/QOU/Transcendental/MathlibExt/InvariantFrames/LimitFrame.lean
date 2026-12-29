import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
import QOU.Transcendental.MathlibExt.InvariantFrames.FrameField

/-!
# A limit of isometric frames is a frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.limit_frame`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **A limit of isometric frames is a frame.** -/
theorem Geometry.limit_frame [FiniteDimensional ℝ E] (G : Geometry T g J Γ) {ι : Type*}
    {U : Filter ι} [U.NeBot] {y : ι → E} {y₀ : E} (h₀ : y₀ ∈ T) (hy : Tendsto y U (𝓝 y₀))
    {e : ι → E →L[ℝ] E} {e₀ e' : E →L[ℝ] E} (he₀ : e₀.IsInvertible) (he : Tendsto e U (𝓝 e'))
    (iso : ∀ᶠ i in U, ∀ v w, g (y i) (e i v) (e i w) = g y₀ (e₀ v) (e₀ w)) :
    (∀ v w, g y₀ (e' v) (e' w) = g y₀ (e₀ v) (e₀ w)) ∧ e'.IsInvertible := by
  have tg : Tendsto (fun i => g (y i)) U (𝓝 (g y₀)) :=
    (G.metric.contDiffAt (G.isOpen.mem_nhds h₀)).continuousAt.tendsto.comp hy
  have tv (v : E) : Tendsto (fun i => e i v) U (𝓝 (e' v)) :=
    ((ContinuousLinearMap.apply ℝ E v).continuous.tendsto e').comp he
  have key (v w : E) : g y₀ (e' v) (e' w) = g y₀ (e₀ v) (e₀ w) := by
    have ca : Continuous fun q : (E →L[ℝ] E →L[ℝ] ℝ) × E × E => q.1 q.2.1 q.2.2 :=
      (continuous_fst.clm_apply (continuous_fst.comp continuous_snd)).clm_apply
        (continuous_snd.comp continuous_snd)
    have h1 := (ca.tendsto (g y₀, e' v, e' w)).comp (tg.prodMk_nhds ((tv v).prodMk_nhds (tv w)))
    refine tendsto_nhds_unique (h1.congr' ?_) tendsto_const_nhds
    filter_upwards [iso] with i hi using hi v w
  refine ⟨key, ?_⟩
  obtain ⟨a, ha⟩ := he₀
  have inj : Function.Injective e'.toLinearMap := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    have h1 : e' v = 0 := hv
    have h2 := key v v
    rw [h1, map_zero] at h2
    by_contra h
    refine (G.pos _ h₀ (e₀ v) fun h3 => h (a.injective ?_)).ne h2
    rw [map_zero, ← h3, ← ha]; rfl
  exact ⟨(LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv,
    ContinuousLinearMap.ext fun _ => rfl⟩

end MathlibExt.InvariantFrames
