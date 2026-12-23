import QOU.Transcendental.MathlibExt.PerronSum.IntegrableLine
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Moving a vertical line of integration

Step of `QOU.Transcendental.MathlibExt.PerronSum`; bean qou-pddf.

Archimedean step: T2 integral_line_eq
-/

set_option autoImplicit false

namespace PerronSum

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **Moving a vertical line of integration.** -/
theorem integral_line_eq {H : ℂ → ℂ} {a b p C : ℝ} (hab : a ≤ b) (hp : 1 < p)
    (hH : DifferentiableOn ℂ H {s | a ≤ s.re ∧ s.re ≤ b})
    (hb : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → ‖H s‖ ≤ C * (1 + |s.im|) ^ (-p)) :
    ∫ t : ℝ, H (a + t * I) = ∫ t : ℝ, H (b + t * I) := by
  have hcont : ∀ x : ℝ, a ≤ x → x ≤ b → Continuous fun t : ℝ => H (x + t * I) := fun x h1 h2 =>
    hH.continuousOn.comp_continuous (by fun_prop) fun t => by simp [h1, h2]
  have hv : ∀ x : ℝ, a ≤ x → x ≤ b →
      Tendsto (fun T : ℝ => ∫ t in (-T)..T, H (x + t * I)) atTop (𝓝 (∫ t : ℝ, H (x + t * I))) :=
    fun x h1 h2 => intervalIntegral_tendsto_integral
      (integrable_line hp (hcont x h1 h2) fun s hs => hb s (hs ▸ h1) (hs ▸ h2))
      tendsto_neg_atTop_atBot tendsto_id
  have hh : ∀ e : ℝ → ℝ, (∀ T, |e T| = |T|) →
      Tendsto (fun T : ℝ => ∫ x in a..b, H (x + e T * I)) atTop (𝓝 0) := fun e he => by
    have h0 : Tendsto (fun T : ℝ => C * (1 + |T|) ^ (-p) * |b - a|) atTop (𝓝 0) := by
      have : Tendsto (fun T : ℝ => 1 + |T|) atTop atTop :=
        tendsto_atTop_add_const_left _ _ tendsto_abs_atTop_atTop
      simpa using (((tendsto_rpow_neg_atTop (by linarith : 0 < p)).comp this).const_mul C).mul_const
        |b - a|
    refine squeeze_zero_norm (fun T => ?_) h0
    refine intervalIntegral.norm_integral_le_of_norm_le_const fun x hx => ?_
    rw [uIoc_of_le hab] at hx
    simpa [he] using hb (x + e T * I) (by simpa using hx.1.le) (by simpa using hx.2)
  have hrect : ∀ T : ℝ, (∫ x in a..b, H (x + (-T : ℝ) * I)) - (∫ x in a..b, H (x + (T : ℝ) * I)) +
      I • (∫ t in (-T)..T, H (b + t * I)) - I • (∫ t in (-T)..T, H (a + t * I)) = 0 := fun T => by
    have := integral_boundary_rect_eq_zero_of_differentiableOn H (a + (-T : ℝ) * I) (b + T * I)
      (hH.mono fun s hs => by
        have := hs.1
        simpa [uIcc_of_le hab] using this)
    simpa using this
  have hlim := (((hh (fun T => -T) (by simp)).sub (hh (fun T => T) (by simp))).add
    ((hv b hab le_rfl).const_smul I)).sub ((hv a le_rfl hab).const_smul I)
  have h0 := tendsto_nhds_unique hlim ((tendsto_congr hrect).2 tendsto_const_nhds)
  simp only [sub_zero, zero_add, smul_eq_mul, ← mul_sub] at h0
  exact (sub_eq_zero.1 ((mul_eq_zero.1 h0).resolve_left I_ne_zero)).symm

end PerronSum
