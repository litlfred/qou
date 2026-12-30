import QOU.Transcendental.MathlibExt.StateHeight.HeightDeriv

/-!
# The primitive is odd and commutes with complex conjugation

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 height_symm
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open ComplexConjugate MeasureTheory in
/-- The primitive is odd, and real on the real axis. -/
theorem height_symm {z : ℂ} (hz : |z.re| < 1) : height (-z) = -height z ∧ height (conj z) = conj (height z) := by
  constructor
  · rw [height, height, neg_mul]
    congr 2
    refine congrArg (fun f : ℝ → ℂ => ∫ t in (0 : ℝ)..1, f t) (funext fun t => ?_)
    rw [heightDer, heightDer, show (Real.pi * (t * -z) / 2 : ℂ) = -(Real.pi * (t * z) / 2) by ring, cos_neg]
  · rw [height, height, map_mul, intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one,
      ← integral_conj]
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    have r : |((t : ℂ) * z).re| < 1 := by
      rw [re_ofReal_mul, abs_mul, abs_of_pos ht.1]
      nlinarith [abs_nonneg z.re, ht.2, ht.1]
    simp only [heightDer]
    rw [← log_conj _ (slitPlane_arg_ne_pi (hasDerivAt_height r).1), map_mul, ← cos_conj, map_div₀, map_mul, map_mul,
      conj_ofReal, conj_ofReal, map_ofNat]

end Complex.StateHeight
