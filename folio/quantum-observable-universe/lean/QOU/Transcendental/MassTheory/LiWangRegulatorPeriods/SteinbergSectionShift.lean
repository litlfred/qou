import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.WindSpec

/-!
# `LiWangRegulatorPeriods`, step 9 of 51: `steinbergSection_shift`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 steinbergSection_shift
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- Change of the logarithm of `1 - z`. -/
theorem steinbergSection_shift {z b b' : ℂ} {k : ℤ} (hz : z ≠ 0) (hb : exp b = 1 - z) (h : b' = b + k *
    (2 * Real.pi * I)) :
    steinbergSection z b' = steinbergSection z b * z ^ (-k) := by
  unfold steinbergSection; split_ifs
  · have h1 := wind_spec hb
    have h2 : wind z b' = wind z b + k := wind_eq (by rw [h]; nth_rewrite 1 [h1]; push_cast; ring)
    unfold steinbergMain
    rw [h2, neg_add, zpow_add₀ hz]; ring
  · have h4 : z ^ (-k) = exp (-k * log z) := by rw [← Int.cast_neg, exp_int_mul, exp_log hz]
    unfold steinbergInverted
    rw [h4, ← exp_add, h]; congr 1
    rw [div_add' _ _ _ two_pi_I_ne]; congr 1; ring

end QOU.MassTheory.LiWangRegulatorPeriods
