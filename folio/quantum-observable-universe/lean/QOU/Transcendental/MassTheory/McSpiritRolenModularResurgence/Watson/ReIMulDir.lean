import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Watson.HasGermNormLe

/-!
# McSpirit–Rolen, Theorem 1.5: Watson's lemma: `re_I_mul_dir`

A step of `Watson`.

Archimedean step: T2 re_I_mul_dir
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The real part of `it e^{-iθ}`. -/
theorem re_I_mul_dir (θ t : ℝ) : (I * t * exp (-(θ * I))).re = t * Real.sin θ := by
  rw [show I * t * exp (-(θ * I)) = (t : ℂ) * (I * exp (((-θ : ℝ) : ℂ) * I)) by
    push_cast; ring_nf, re_ofReal_mul, I_mul_re, exp_ofReal_mul_I_im, Real.sin_neg, neg_neg]

end QOU.MassTheory.McSpiritRolenModularResurgence
