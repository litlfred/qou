import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.CosFLower

/-!
# The integral of the logarithm of the factors: `abs_cosF_le`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `abs_cosF_le`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

theorem abs_cosF_le (b x : ℝ) : |cosF b x| ≤ 4 := by
  rw [cosF, abs_le]
  constructor <;> linarith [Real.neg_one_le_cos b, Real.cos_le_one b, Real.neg_one_le_cos x,
    Real.cos_le_one x]

end MathlibExt.MurakamiYokota
