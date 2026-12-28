import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.ToUpperInvolutive

/-!
# Resurgence of partial theta series: the right half-plane: `toUpper_sector`

A step of `HalfPlane`.

Archimedean step: T2 toUpper_sector
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The coordinate `toUpper` maps a cone into a sector. -/
theorem toUpper_sector {b : ℕ} (hb : 0 < b) {r : ℝ} (hr : r ≠ 0) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (fun x => toUpper b x - r) (𝓝[cone (I / (2 * π * b * r)) δ] (I / (2 * π * b * r)))
      (𝓝[sector (δ / 2)] 0) := by
  set x₀ : ℂ := I / (2 * π * b * r) with hx₀
  have hbr : (0 : ℝ) < b := by exact_mod_cast hb
  have hπ := Real.pi_pos
  have h1 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have h2 : (r : ℂ) ≠ 0 := by exact_mod_cast hr
  have h3 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hx0 : x₀ ≠ 0 := by rw [hx₀]; exact div_ne_zero I_ne_zero (by simp [h1, h2, h3])
  have hn0 : 0 < ‖x₀‖ := norm_pos_iff.2 hx0
  have hb0 : toUpper b x₀ = r := toUpper_boundary hb hr
  have hc : ContinuousAt (toUpper b) x₀ := by
    unfold toUpper
    exact continuousAt_const.div (by fun_prop) (by simp [h1, hx0, h3])
  refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
  · have := hc.tendsto.sub_const (r : ℂ)
    rw [hb0, sub_self] at this
    exact this.mono_left nhdsWithin_le_nhds
  · have hle : ∀ᶠ x : ℂ in 𝓝 x₀, ‖x‖ ≤ 2 * ‖x₀‖ :=
      (continuous_norm.tendsto x₀).eventually (ge_mem_nhds (by linarith))
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hle] with x hx h4
    have hre := cone_re hδ hx
    have hxn : x ≠ 0 := fun h => by simp [h] at hre
    have hn : 0 < ‖x‖ := norm_pos_iff.2 hxn
    have hd : 0 < ‖x - x₀‖ := norm_pos_iff.2 (sub_ne_zero.2 hx.1)
    have e1 : toUpper b x - r = I * (x₀ - x) / (2 * π * b * (x * x₀)) := by
      rw [← hb0, toUpper, toUpper]; field_simp
    have hno : ‖toUpper b x - r‖ = ‖x - x₀‖ / (2 * π * b * (‖x‖ * ‖x₀‖)) := by
      rw [e1, norm_div, norm_mul, norm_I, one_mul, norm_sub_rev, norm_mul, norm_mul, norm_mul,
        norm_mul, Complex.norm_real, Real.norm_of_nonneg hπ.le, Complex.norm_natCast]
      norm_num
    have him : (toUpper b x - r).im = x.re / (2 * π * b * ‖x‖ ^ 2) := by
      rw [sub_im, ofReal_im, sub_zero, toUpper_im]; field_simp
    refine ⟨norm_pos_iff.1 (by rw [hno]; positivity), ?_⟩
    rw [hno, him, div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]
    have h7 : ‖x‖ * (δ * ‖x - x₀‖) ≤ 2 * ‖x₀‖ * x.re :=
      mul_le_mul h4 hx.2 (by positivity) (by positivity)
    have h8 : 0 ≤ 2 * π * b * ‖x‖ := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h7 h8]

end MathlibExt.PartialTheta
