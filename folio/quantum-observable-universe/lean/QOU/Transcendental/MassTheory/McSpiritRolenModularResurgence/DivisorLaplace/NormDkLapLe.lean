import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.DkLapNeg

/-!
# Divisor sums of a Laplace integral: `norm_dkLap_le`

A step of `DivisorLaplace`.

Archimedean step: T2 norm_dkLap_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

theorem norm_dkLap_le {e : ℂ} (hn : ‖e‖ = 1) (he : e.im ≠ 0) {X : ℂ} (hX : 0 < (X * e).re) :
    ‖dkLap e X‖ ≤ 2 / |e.im| / (X * e).re ^ 2 := by
  refine (norm_integral_le_of_norm_le ((integrable_pow_mul_exp hX 1).const_mul _)
    ((ae_restrict_mem measurableSet_Ioi).mono fun s hs =>
      norm_exp_mul_le (C := 2 / |e.im|) hn
        ((norm_dk_le hn he 1 hs).trans (by rw [pow_one])))).trans (le_of_eq ?_)
  rw [integral_const_mul, integral_pow_mul_exp_real hX 1]
  simp; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
