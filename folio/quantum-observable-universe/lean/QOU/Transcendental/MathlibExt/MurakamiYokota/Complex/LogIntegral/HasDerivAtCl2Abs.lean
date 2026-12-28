import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.CosFEq

/-!
# The integral of the logarithm of the factors: `hasDerivAt_Cl_2_abs`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `hasDerivAt_Cl_2_abs`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

theorem hasDerivAt_Cl_2_abs {s : ℝ} (h0 : s ≠ 0) (h1 : |s| < 2 * Real.pi) :
    HasDerivAt Cl_2 (-Real.log (|2 * Real.sin (s / 2)|)) s := by
  obtain ⟨h2, h3⟩ := abs_lt.1 h1
  rcases lt_or_gt_of_ne h0 with h | h
  · have k := (QOU.Knot.hasDerivAt_Cl_2_series (θ := -s) (by linarith) (by linarith)).comp s
      (hasDerivAt_neg s)
    have k2 := k.neg
    have e : (-(Cl_2 ∘ Neg.neg)) = Cl_2 := by
      funext y; simp only [Pi.neg_apply, Function.comp]; rw [Cl_2_neg, neg_neg]
    rw [e] at k2
    refine k2.congr_deriv ?_
    have : 0 < Real.sin (-s / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    rw [neg_div, Real.sin_neg] at this
    rw [abs_of_neg (by linarith), neg_div, Real.sin_neg]
    simp
  · have k := QOU.Knot.hasDerivAt_Cl_2_series (θ := s) h (by linarith)
    have : 0 < Real.sin (s / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    rwa [abs_of_pos (by linarith)]

end MathlibExt.MurakamiYokota
