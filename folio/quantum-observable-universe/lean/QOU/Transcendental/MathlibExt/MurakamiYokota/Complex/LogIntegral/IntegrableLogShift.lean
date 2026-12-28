import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.AbsLogCosFLe

/-!
# The integral of the logarithm of the factors: `integrable_log_shift`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `integrable_log_shift`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

theorem integrable_log_shift (a b c : ℝ) :
    IntervalIntegrable (fun x => Real.log (|x - c| / 3)) volume a b := by
  have h := (intervalIntegral.intervalIntegrable_log' (a := (a - c) / 3) (b := (b - c) / 3))
  have h2 := (h.comp_mul_left (c := (1 / 3 : ℝ))).comp_sub_right c
  have e : (fun x => Real.log (|x - c| / 3)) = fun x => Real.log (1 / 3 * (x - c)) := by
    funext x
    rw [← Real.log_abs (1 / 3 * (x - c)), abs_mul]
    congr 1; norm_num; ring
  rw [e]
  convert h2 using 1 <;> ring

end MathlibExt.MurakamiYokota
