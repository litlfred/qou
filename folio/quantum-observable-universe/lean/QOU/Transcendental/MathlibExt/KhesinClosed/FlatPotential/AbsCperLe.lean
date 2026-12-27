import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.CperExp

/-!
# The flat angle has the weak derivative of a potential: `abs_cper_le`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 abs_cper_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma abs_cper_le (z : Circle) : |cper z| ≤ 5 := by
  have hp := Real.pi_pos
  have h1 := Complex.abs_arg_le_pi z
  have h2 := abs_flat_sub_le 0 (Complex.arg z)
  have h3 : flat 0 = 0 := intervalIntegral.integral_same
  rw [h3, sub_zero, sub_zero] at h2
  rw [cper, abs_div, abs_of_pos (by positivity : 0 < 2 * Real.pi), div_le_iff₀ (by positivity)]
  have h4 := abs_sub (flat (Complex.arg z)) (Complex.arg z)
  linarith

end

end MathlibExt.KhesinClosed
