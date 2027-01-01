import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.HasDerivAtCl2Abs

/-!
# The integral of the logarithm of the factors: `hasDerivAt_clPair`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `hasDerivAt_clPair`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

/-- The derivative of `-Cl₂(x + b) - Cl₂(x - b)`. -/
theorem hasDerivAt_clPair {b x : ℝ} (h1 : x + b ≠ 0) (h2 : x - b ≠ 0) (h3 : |x + b| < 2 * Real.pi)
    (h4 : |x - b| < 2 * Real.pi) :
    HasDerivAt (fun x => -Cl_2 (x + b) - Cl_2 (x - b)) (Real.log |cosF b x|) x := by
  have k1 := (hasDerivAt_Cl_2_abs h1 h3).comp_add_const x b
  have k2 := (hasDerivAt_Cl_2_abs h2 h4).comp_sub_const x b
  refine (k1.neg.sub k2).congr_deriv ?_
  have s0 : ∀ s : ℝ, s ≠ 0 → |s| < 2 * Real.pi → |2 * Real.sin (s / 2)| ≠ 0 := fun s a c => by
    refine abs_ne_zero.2 (mul_ne_zero two_ne_zero fun h => ?_)
    obtain ⟨c1, c2⟩ := abs_lt.1 c
    have := (Real.sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith)).1 h
    exact a (by linarith)
  rw [cosF_eq, show 4 * Real.sin ((x + b) / 2) * Real.sin ((x - b) / 2) =
    (2 * Real.sin ((x + b) / 2)) * (2 * Real.sin ((x - b) / 2)) by ring,
    abs_mul (2 * Real.sin ((x + b) / 2)), Real.log_mul (s0 _ h1 h3) (s0 _ h2 h4)]
  ring

end MathlibExt.MurakamiYokota
