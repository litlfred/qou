/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-!
# `lintegral_gamma`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_gamma`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Euler's integral for `Γ(a)` with a rate `r`. -/
theorem lintegral_gamma {a r : ℝ} (ha : 0 < a) (hr : 0 < r) :
    ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (t ^ (a - 1) * exp (-(r * t)))
      = ENNReal.ofReal ((1 / r) ^ a * Real.Gamma a) := by
  have h := integral_rpow_mul_exp_neg_mul_Ioi ha hr
  have hi : IntegrableOn (fun t : ℝ => t ^ (a - 1) * exp (-(r * t))) (Ioi 0) := by
    by_contra hc
    rw [integral_undef hc] at h
    have : 0 < (1 / r) ^ a * Real.Gamma a :=
      mul_pos (rpow_pos_of_pos (by positivity) _) (Real.Gamma_pos_of_pos ha)
    exact this.ne h
  rw [← h, ofReal_integral_eq_lintegral_ofReal hi]
  exact (ae_restrict_iff' measurableSet_Ioi).2 (ae_of_all _ fun t ht =>
    mul_nonneg (rpow_nonneg (le_of_lt ht) _) (exp_pos _).le)

end MathlibExt.WatsonFCC
