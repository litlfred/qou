import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.RadialLimitOfSector

/-!
# Resurgence of partial theta series: the right half-plane: `EvenPeriodic.radialLimit_zero`

A step of `HalfPlane`.

Archimedean step: T2 EvenPeriodic.radialLimit_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- At the point `x₀ = 0` the partial theta series tends to `0`. -/
theorem EvenPeriodic.radialLimit_zero (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) :
    HasRadialLimit (fun x => partialTheta g (toUpper b x)) 0 0 := fun δ hδ => by
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hπ := Real.pi_pos
  -- the coefficients `n g(n)` over the squares
  obtain ⟨C, hC, hb'⟩ : ∃ C : ℝ, 0 ≤ C ∧ ∀ w : ℂ, 1 ≤ w.im →
      ‖partialTheta g w‖ ≤ C * Real.exp (-(2 * π * w.im)) := by
    have hq : QCoeff (fun n => sq g n * (n : ℂ) ^ (-((-1 / 2 : ℝ) : ℂ))) := by
      refine ⟨by simp [h.qCoeff.zero], fun y hy => h.qCoeff.summable_pow (-1 / 2) hy⟩
    exact hq.decay fun z hz => (h.qCoeff.summable_qser (-1 / 2) hz).hasSum
  have him : Tendsto (fun x => (toUpper b x).im) (𝓝[cone 0 δ] 0) atTop := by
    have h1 : Tendsto (fun x : ℂ => δ / (2 * π * b) * ‖x‖⁻¹) (𝓝[cone 0 δ] 0) atTop := by
      refine Tendsto.const_mul_atTop (by positivity) (tendsto_inv_nhdsGT_zero.comp ?_)
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · simpa using (continuous_norm.tendsto (0 : ℂ)).mono_left nhdsWithin_le_nhds
      · exact eventually_nhdsWithin_of_forall fun x hx => norm_pos_iff.2 hx.1
    refine tendsto_atTop_mono' _ (eventually_nhdsWithin_of_forall fun x hx => ?_) h1
    have hn : 0 < ‖x‖ := norm_pos_iff.2 hx.1
    have h2 : δ * ‖x‖ ≤ x.re := by simpa using hx.2
    beta_reduce
    rw [toUpper_im]
    calc δ / (2 * π * b) * ‖x‖⁻¹ = (2 * π * b)⁻¹ * (δ * ‖x‖ / ‖x‖ ^ 2) := by field_simp
      _ ≤ _ := by gcongr
  have h3 : Tendsto (fun x => C * Real.exp (-(2 * π * (toUpper b x).im))) (𝓝[cone 0 δ] 0) (𝓝 0) :=
      by
    have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
      (him.const_mul_atTop (show 0 < 2 * π by positivity))).const_mul C
    simpa using this
  exact squeeze_zero_norm' ((him.eventually_ge_atTop 1).mono fun x hx => hb' _ hx) h3

end MathlibExt.PartialTheta
