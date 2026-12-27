import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.NrmCrossLe

/-!
# The circle map of a closed curve in `ℝ³`: `abs_monoField_dot_le`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 abs_monoField_dot_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The vector potential is bounded by `1/|r|` on the half space of its direction. -/
lemma abs_monoField_dot_le {N r : E3} (hN : N ⬝ᵥ N = 1) (hr : 0 < nrm r) (h : 0 ≤ N ⬝ᵥ r)
    (v : E3) : |monoField N r ⬝ᵥ v| ≤ nrm v / nrm r := by
  have hN1 : nrm N = 1 := by
    have := nrm_sq N
    rw [hN] at this
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg _) two_ne_zero).1 this
  have h1 : nrm (N ⨯₃ r) ≤ nrm r := (nrm_cross_le N r).trans_eq (by rw [hN1, one_mul])
  have h2 : |(N ⨯₃ r) ⬝ᵥ v| ≤ nrm r * nrm v :=
    (abs_dot_le _ _).trans (mul_le_mul_of_nonneg_right h1 (nrm_nonneg _))
  have hp : 0 < nrm r * (nrm r + N ⬝ᵥ r) := by positivity
  rw [monoField, smul_dotProduct, smul_eq_mul, abs_mul, abs_of_nonneg (inv_nonneg.2 hp.le),
    inv_mul_le_iff₀ hp]
  refine h2.trans ?_
  have h3 : nrm r * (nrm r + N ⬝ᵥ r) * (nrm v / nrm r) = (nrm r + N ⬝ᵥ r) * nrm v := by
    field_simp
  rw [h3]
  exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right h) (nrm_nonneg _)

end MathlibExt.KhesinClosed
