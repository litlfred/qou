import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A small motion in a ball

For a smooth function `b` with support in a ball, and a small vector `v`, the map `x ↦ x + b x • v` is a diffeomorphism that preserves the
orientation and the ball.

Archimedean step: T3 exists_bump_motion
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Metric Filter Topology

/-- **A small motion in a ball.** -/
theorem exists_bump_motion {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] {q : E} {r : ℝ}
    {b : E → ℝ} (hb : ContDiff ℝ 1 b) {ρ : ℝ} (hρ : ρ < r) (hsupp : ∀ x, b x ≠ 0 → x ∈ closedBall q ρ) :
    ∃ ε > 0, ∀ v : E, ‖v‖ < ε → ∃ Φ : E ≃ₜ E, (∀ x, Φ x = x + b x • v) ∧ (∀ x, 0 < (fderiv ℝ Φ x).det) ∧
      ∀ x ∈ ball q r, Φ x ∈ ball q r := by
  have hc : HasCompactSupport b := HasCompactSupport.intro (isCompact_closedBall q ρ) fun x hx => by
    by_contra h; exact hx (hsupp x h)
  obtain ⟨L, hL⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hc hb (by simp)
  obtain ⟨M, hM⟩ := hc.exists_bound_of_continuous hb.continuous
  have hdet : ∀ᶠ T : E →L[ℝ] E in 𝓝 (ContinuousLinearMap.id ℝ E), 0 < T.det := by
    refine ContinuousLinearMap.continuous_det.continuousAt.eventually (lt_mem_nhds ?_)
    show (0 : ℝ) < LinearMap.det LinearMap.id
    rw [LinearMap.det_id]; exact one_pos
  obtain ⟨δ, hδ, hδd⟩ := Metric.eventually_nhds_iff.1 hdet
  have h1 : ∀ᶠ ε : ℝ in 𝓝[>] 0, 0 < ε ∧ L * ε < 1 / 2 ∧ L * ε < δ ∧ M * ε < r - ρ := by
    have h2 : ∀ c d : ℝ, 0 < d → ∀ᶠ ε : ℝ in 𝓝[>] 0, c * ε < d := fun c d hd => by
      have : Tendsto (fun ε : ℝ => c * ε) (𝓝[>] 0) (𝓝 (c * 0)) := ((continuous_const.mul continuous_id).tendsto 0).mono_left nhdsWithin_le_nhds
      exact this.eventually (gt_mem_nhds (by simpa using hd))
    filter_upwards [self_mem_nhdsWithin, h2 L (1 / 2) (by norm_num), h2 L δ hδ, h2 M (r - ρ) (by linarith)] with ε a b c d using ⟨a, b, c, d⟩
  obtain ⟨ε, hε, e1, e2, e3⟩ := h1.exists
  have hL0 : (0 : ℝ) ≤ L := L.2
  refine ⟨ε, hε, fun v hv => ?_⟩
  have hLv : L * ‖v‖ ≤ L * ε := mul_le_mul_of_nonneg_left hv.le hL0
  have happ : ApproximatesLinearOn (fun x => x + b x • v) ((ContinuousLinearEquiv.refl ℝ E : E ≃L[ℝ] E) : E →L[ℝ] E) univ (1 / 2 : NNReal) :=
    fun x _ y _ => by
      have h3 : x + b x • v - (y + b y • v) - ((ContinuousLinearEquiv.refl ℝ E : E ≃L[ℝ] E) : E →L[ℝ] E) (x - y) = (b x - b y) • v := by
        show x + b x • v - (y + b y • v) - (x - y) = _
        rw [sub_smul]; abel
      rw [h3, norm_smul]
      have h4 : ‖b x - b y‖ ≤ L * ‖x - y‖ := by simpa [dist_eq_norm] using hL.dist_le_mul x y
      calc ‖b x - b y‖ * ‖v‖ ≤ L * ‖x - y‖ * ‖v‖ := mul_le_mul_of_nonneg_right h4 (norm_nonneg v)
        _ = L * ‖v‖ * ‖x - y‖ := by ring
        _ ≤ (1 / 2 : NNReal) * ‖x - y‖ := mul_le_mul_of_nonneg_right (by push_cast; linarith) (norm_nonneg _)
  have hN : Subsingleton E ∨ (1 / 2 : NNReal) < ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊⁻¹ := by
    rcases subsingleton_or_nontrivial E with h | h
    · exact .inl h
    · refine .inr ?_
      have : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 := NNReal.eq ContinuousLinearMap.norm_id
      rw [this, inv_one]; exact NNReal.half_lt_self one_ne_zero
  refine ⟨happ.toHomeomorph _ hN, fun x => rfl, fun x => ?_, fun x hx => ?_⟩
  · have h3 : HasFDerivAt (fun x => x + b x • v) (ContinuousLinearMap.id ℝ E + (fderiv ℝ b x).smulRight v) x :=
      (hasFDerivAt_id x).add (((hb.differentiable (by simp)) x).hasFDerivAt.smul_const v)
    have h4 : fderiv ℝ (happ.toHomeomorph _ hN) x = _ := h3.fderiv
    rw [h4]
    refine hδd ?_
    rw [dist_eq_norm, add_sub_cancel_left, ContinuousLinearMap.norm_smulRight_apply]
    exact ((mul_le_mul_of_nonneg_right (norm_fderiv_le_of_lipschitz ℝ hL) (norm_nonneg v)).trans hLv).trans_lt e2
  · show x + b x • v ∈ ball q r
    by_cases h0 : b x = 0
    · rwa [h0, zero_smul, add_zero]
    · rw [mem_ball, dist_eq_norm, add_sub_right_comm]
      have h5 : ‖x - q‖ ≤ ρ := by simpa [dist_eq_norm] using hsupp x h0
      have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM x)
      have h6 : ‖b x • v‖ ≤ M * ε := by
        rw [norm_smul]; exact mul_le_mul (hM x) hv.le (norm_nonneg v) hM0
      linarith [norm_add_le (x - q) (b x • v)]

end QOU.HyperbolicVolume.Neumann
