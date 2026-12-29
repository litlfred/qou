import QOU.Transcendental.MassTheory.CrewPartialTheta.FormalSeries.HasSumFour

/-!
# Resurgence of partial theta series: the asymptotic series and its Borel transform: `constTerm_eq`

A step of `FormalSeries`.

Archimedean step: T2 constTerm_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem constTerm_eq (N b : ℕ) (g : ℤ → ℂ) :
    PowerSeries.coeff 0 (formalSeries N b g) = (∑' l, medCoeff N g l) := by
  have h := (hasSum_four one_ne_zero N g).mul_left (-(N / (2 * π ^ 2)) : ℂ)
  have hp : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [show (fun l : ℕ => (-(N / (2 * π ^ 2)) : ℂ) * (four N g l / l ^ (2 * 1))) =
    fun l => medCoeff N g l by funext l; rw [medCoeff]; ring] at *
  rw [h.tsum_eq, formalSeries, PowerSeries.coeff_mk]
  norm_num [Nat.factorial]
  field_simp

end MathlibExt.PartialTheta
