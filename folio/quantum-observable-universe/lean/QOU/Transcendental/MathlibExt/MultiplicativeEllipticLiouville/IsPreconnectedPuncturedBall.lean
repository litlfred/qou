import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.ExistsZpowMemClosedAnnulus
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 2 of 8: `isPreconnected_puncturedBall`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isPreconnected_puncturedBall
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- Any punctured open disc `Metric.ball 0 R \ {0}` (`0 < R`) is preconnected in `ℂ`. -/
theorem isPreconnected_puncturedBall {R : ℝ} (hR : 0 < R) :
    IsPreconnected (Metric.ball (0 : ℂ) R \ {(0 : ℂ)}) := by
  set S : Set ℂ := {u : ℂ | u.re < Real.log R} with hSdef
  have hconv : Convex ℝ S := by
    intro x hx y hy a b ha hb hab
    simp only [hSdef, Set.mem_setOf_eq, Complex.add_re, Complex.real_smul, Complex.mul_re,
      Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] at hx hy ⊢
    rcases eq_or_lt_of_le ha with rfl | ha'
    · simp only [zero_add] at hab; subst hab; linarith
    · calc a * x.re + b * y.re
          < a * Real.log R + b * Real.log R := by
            have h1 : a * x.re < a * Real.log R := mul_lt_mul_of_pos_left hx ha'
            have h2 : b * y.re ≤ b * Real.log R := mul_le_mul_of_nonneg_left hy.le hb
            linarith
        _ = (a + b) * Real.log R := by ring
        _ = Real.log R := by rw [hab, one_mul]
  have hne : S.Nonempty := ⟨((Real.log R - 1 : ℝ) : ℂ), by simp [hSdef]⟩
  have himg : Complex.exp '' S = Metric.ball (0 : ℂ) R \ {(0 : ℂ)} := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      simp only [hSdef, Set.mem_setOf_eq] at hu
      refine ⟨?_, Complex.exp_ne_zero u⟩
      rw [mem_ball, dist_zero_right, Complex.norm_exp, ← Real.exp_log hR]
      exact Real.exp_lt_exp.mpr hu
    · rintro ⟨hzR, hz0⟩
      simp only [mem_ball, dist_zero_right] at hzR
      have hz_ne : z ≠ 0 := by simpa using hz0
      refine ⟨Complex.log z, ?_, Complex.exp_log hz_ne⟩
      simp only [hSdef, Set.mem_setOf_eq, Complex.log_re]
      exact Real.log_lt_log (norm_pos_iff.mpr hz_ne) hzR
  rw [← himg]
  exact (hconv.isPreconnected).image _ Complex.continuous_exp.continuousOn
end MultiplicativeEllipticLiouville
