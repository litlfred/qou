import QOU.Transcendental.MathlibExt.MedianSum.Dual.IntegralPowMulExp

/-!
# Ray integrals of a function with a second expansion at `0`: `integrable_pow_mul_exp`

A step of `Dual`.

Archimedean step: T2 integrable_pow_mul_exp
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem integrable_pow_mul_exp {a : ℝ} (ha : 0 < a) (n : ℕ) :
    IntegrableOn (fun s : ℝ => Real.exp (-(a * s)) * s ^ n) (Ioi 0) := by
  have h := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := n) (b := a)
    (by linarith [n.cast_nonneg (α := ℝ)]) zero_lt_one ha
  refine h.congr_fun (fun s _ => ?_) measurableSet_Ioi
  simp only [Real.rpow_natCast, Real.rpow_one, neg_mul]
  ring

end MathlibExt.MedianSum
