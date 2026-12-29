/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.VerticalLineShift.SymmetricIntegral
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# Shifting a vertical line of integration across a simple pole

If `h(s)/(s - p)` tends to zero uniformly in the strip `a ≤ Re s ≤ b` as `|Im s| → ∞`, its integrals over the two
edges differ by `2π h(p)`. Subtracting `h(p)/(s - p)` leaves a holomorphic function, to which Cauchy's theorem
on a tall rectangle applies; the subtracted part is an explicit integral. With `h(p) = 0` there is no pole and
the two integrals agree.

Archimedean step: T3 `integral_vertical_sub_eq_residue`
-/

set_option autoImplicit false

namespace Complex

open MeasureTheory Set Filter Topology intervalIntegral

/-- **Shifting a vertical line across a simple pole.** `h` is holomorphic near the strip
`a ≤ Re s ≤ b`, `a < p < b`, and `h(s)/(s-p)` is bounded in the strip by `B |Im s|` with
`B → 0`. If it is integrable on both edges, the two integrals differ by `2π h(p)`. -/
theorem integral_vertical_sub_eq_residue {h : ℂ → ℂ} {a b p : ℝ} {U : Set ℂ} {B : ℝ → ℝ}
    (hap : a < p) (hpb : p < b) (hU : IsOpen U) (hsub : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → s ∈ U)
    (hh : DifferentiableOn ℂ h U) (hB : Tendsto B atTop (𝓝 0))
    (hbd : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → 1 ≤ |s.im| → ‖h s / (s - p)‖ ≤ B |s.im|)
    (ha : Integrable fun y : ℝ => h (a + y * I) / (a + y * I - p))
    (hb : Integrable fun y : ℝ => h (b + y * I) / (b + y * I - p)) :
    (∫ y : ℝ, h (b + y * I) / (b + y * I - p)) - (∫ y : ℝ, h (a + y * I) / (a + y * I - p))
      = 2 * Real.pi * h p := by
  have hpU : U ∈ 𝓝 (p : ℂ) := hU.mem_nhds (hsub _ (by simpa using hap.le) (by simpa using hpb.le))
  have hf : DifferentiableOn ℂ (dslope h p) U := (differentiableOn_dslope hpU).2 hh
  have hfe : ∀ s : ℂ, s ≠ p → dslope h p s = h s / (s - p) - h p * (s - p)⁻¹ := by
    intro s hs
    rw [dslope_of_ne _ hs, slope_def_field]; ring
  have hline : ∀ (c : ℝ), c ≠ p → ∀ y : ℝ, dslope h p (c + y * I)
      = h (c + y * I) / (c + y * I - p) - h p * (((c - p : ℝ) : ℂ) + y * I)⁻¹ := by
    intro c hc y
    rw [hfe]
    · congr 3; push_cast; ring
    · intro h; apply hc; simpa using congrArg re h
  have hvert : ∀ (c : ℝ), c ≠ p → Integrable (fun y : ℝ => h (c + y * I) / (c + y * I - p)) →
      ∀ T : ℝ, ∫ y in (-T)..T, dslope h p (c + y * I)
      = (∫ y in (-T)..T, h (c + y * I) / (c + y * I - p))
        - h p * ∫ y in (-T)..T, (((c - p : ℝ) : ℂ) + y * I)⁻¹ := by
    intro c hc hi T
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub hi.intervalIntegrable
      ((continuous_const.fun_mul (Continuous.fun_inv₀ (f := fun y : ℝ => ((c - p : ℝ) : ℂ) + y * I) (by fun_prop)
        fun y h => sub_ne_zero.2 hc (by simpa using congrArg re h))).intervalIntegrable _ _)]
    exact integral_congr fun y _ => hline c hc y
  -- the rectangle identity
  have hrect : ∀ T : ℝ, (∫ x in a..b, dslope h p (x + (-T : ℝ) * I))
      - (∫ x in a..b, dslope h p (x + (T : ℝ) * I))
      + I * (∫ y in (-T)..T, dslope h p (b + y * I))
      - I * (∫ y in (-T)..T, dslope h p (a + y * I)) = 0 := by
    intro T
    have := integral_boundary_rect_eq_zero_of_differentiableOn (dslope h p)
      (⟨a, -T⟩ : ℂ) (⟨b, T⟩ : ℂ) (hf.mono (fun s hs => by
        have h1 := hs.1
        simp only [mem_preimage, uIcc_of_le (hap.trans hpb).le] at h1
        exact hsub s h1.1 h1.2))
    simpa using this
  have hhor : ∀ ε : ℝ, |ε| = 1 →
      Tendsto (fun T : ℝ => ∫ x in a..b, dslope h p (x + (ε * T : ℝ) * I)) atTop (𝓝 0) := by
    intro ε hε
    have hbound : Tendsto (fun T : ℝ => (B T + ‖h p‖ * T⁻¹) * |b - a|) atTop (𝓝 0) := by
      have := (hB.add (tendsto_inv_atTop_zero.const_mul ‖h p‖)).mul_const |b - a|
      simpa using this
    refine squeeze_zero_norm' ?_ hbound
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with T hT
    refine norm_integral_le_of_norm_le_const fun x hx => ?_
    rw [uIoc_of_le (hap.trans hpb).le] at hx
    have habs : |ε * T| = T := by rw [abs_mul, hε, one_mul, abs_of_nonneg (by linarith)]
    have hsim : ((x : ℂ) + (ε * T : ℝ) * I).im = ε * T := by simp
    have hsre : ((x : ℂ) + (ε * T : ℝ) * I).re = x := by simp
    have hge : T ≤ ‖(x : ℂ) + (ε * T : ℝ) * I - p‖ := by
      refine le_trans ?_ (abs_im_le_norm _)
      rw [sub_im, hsim, ofReal_im, sub_zero, habs]
    have hne : (x : ℂ) + (ε * T : ℝ) * I ≠ p := by
      intro h0; rw [h0, sub_self, norm_zero] at hge; linarith
    rw [hfe _ hne]
    refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
    · have := hbd ((x : ℂ) + (ε * T : ℝ) * I) (by rw [hsre]; exact hx.1.le) (by rw [hsre]; exact hx.2)
        (by rw [hsim, habs]; exact hT)
      rwa [hsim, habs] at this
    · rw [norm_mul, norm_inv]
      gcongr
  have hB1 := intervalIntegral_tendsto_integral hb tendsto_neg_atTop_atBot tendsto_id
  have hA1 := intervalIntegral_tendsto_integral ha tendsto_neg_atTop_atBot tendsto_id
  have hB2 := (tendsto_integral_inv_add_mul_I (sub_pos.2 hpb).ne').const_mul (h p)
  have hA2 := (tendsto_integral_inv_add_mul_I (sub_neg.2 hap).ne).const_mul (h p)
  rw [sign_pos (sub_pos.2 hpb)] at hB2
  rw [sign_neg (sub_neg.2 hap)] at hA2
  simp only [SignType.coe_one, SignType.coe_neg_one, one_mul, neg_mul, ofReal_neg] at hA2 hB2
  have hR := (((hhor (-1) (by simp)).sub (hhor 1 (by simp))).add
    ((hB1.sub hB2).const_mul I)).sub ((hA1.sub hA2).const_mul I)
  have hz := tendsto_nhds_unique (hR.congr' (Eventually.of_forall fun T => by
    have h1 := hrect T
    rw [hvert b hpb.ne' hb, hvert a hap.ne ha] at h1
    simpa using h1)) tendsto_const_nhds
  have hI := mul_left_cancel₀ I_ne_zero (show I * ((∫ y : ℝ, h (b + y * I) / (b + y * I - p))
    - (∫ y : ℝ, h (a + y * I) / (a + y * I - p))) = I * (2 * Real.pi * h p) by
      linear_combination hz)
  exact hI

end Complex
