import QOU.Transcendental.BringsSurface.BringUTContactChirality.ReebContractionZero
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!
# `BringUTContactChirality`, step 3 of 7: `reeb_positively_transverse`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reeb_positively_transverse
-/

namespace QOU.Brings.UTContactChirality
open Real

/-- **Reeb strands are positively transverse**: `α(R) > 0`. -/
theorem reeb_positively_transverse (y θ : ℝ) (hy : y ≠ 0) :
    0 < (cos θ / y) * (y * cos θ) + (sin θ / y) * (y * sin θ) + 0 * (-cos θ) := by
  have h := reeb_alpha_eq_one (sin_sq_add_cos_sq θ) (IsUnit.mk0 y hy)
  simp only [Ring.inverse_eq_inv] at h
  simp only [div_eq_mul_inv]; rw [h]; norm_num
end QOU.Brings.UTContactChirality
