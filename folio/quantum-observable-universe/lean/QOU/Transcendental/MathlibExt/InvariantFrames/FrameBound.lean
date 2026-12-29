import QOU.Transcendental.MathlibExt.InvariantFrames.FrameField
import QOU.Transcendental.MathlibExt.KillingRigidity.ExistsLowerBound

/-!
# Isometric frames over near points are bounded

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_frame_bound`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **Isometric frames over near points are bounded.** -/
theorem Geometry.exists_frame_bound [FiniteDimensional ℝ E] (G : Geometry T g J Γ) {y₀ : E}
    (h₀ : y₀ ∈ T) (e₀ : E →L[ℝ] E) : ∃ C, ∀ᶠ y in 𝓝 y₀, ∀ e : E →L[ℝ] E,
      (∀ v w, g y (e v) (e w) = g y₀ (e₀ v) (e₀ w)) → ‖e‖ ≤ C := by
  obtain ⟨c, hc, hlow⟩ := LocalAction.exists_lower_bound
    (T := ContinuousLinearMap.id ℝ (E →L[ℝ] E →L[ℝ] ℝ)) one_pos
    (fun k v w => by rw [one_mul]; exact k.le_opNorm₂ v w)
    (G.metric.contDiffAt (G.isOpen.mem_nhds h₀)).continuousAt (G.pos y₀ h₀)
  let M := ‖g y₀‖ * ‖e₀‖ * ‖e₀‖
  have hM : 0 ≤ M := by positivity
  refine ⟨√(M / c), ?_⟩
  filter_upwards [hlow] with y hy e he
  refine e.opNorm_le_bound (Real.sqrt_nonneg _) fun v => ?_
  have h1 := hy (e v)
  have h2 : g y₀ (e₀ v) (e₀ v) ≤ M * ‖v‖ ^ 2 := by
    refine (le_abs_self _).trans (((g y₀).le_opNorm₂ _ _).trans ?_)
    have h3 := e₀.le_opNorm v
    calc ‖g y₀‖ * ‖e₀ v‖ * ‖e₀ v‖ ≤ ‖g y₀‖ * (‖e₀‖ * ‖v‖) * (‖e₀‖ * ‖v‖) := by gcongr
      _ = M * ‖v‖ ^ 2 := by simp only [M]; ring
  have h4 : ‖e v‖ ^ 2 ≤ M / c * ‖v‖ ^ 2 := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hc]
    have h5 : g y (e v) (e v) = g y₀ (e₀ v) (e₀ v) := he v v
    change _ ≤ g y (e v) (e v) at h1
    linarith
  refine Real.le_sqrt_of_sq_le h4 |>.trans ?_
  rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (norm_nonneg v)]

end MathlibExt.InvariantFrames
