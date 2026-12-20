import QOU.Transcendental.BringsSurface.BringUTContactChirality.ContactOrientationsOpposite
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!
# `BringUTContactChirality`, step 5 of 7: `legendrian_duality`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 legendrian_duality
-/

namespace QOU.Brings.UTContactChirality
open Real

/-- **Legendrian duality**: the geodesic spray is `η`-horizontal and the fibre is `α`-horizontal. -/
theorem legendrian_duality (y θ : ℝ) (hy : y ≠ 0) :
    (1 / y) * (y * cos θ) + 0 * (y * sin θ) + 1 * (-cos θ) = 0 ∧
    (cos θ / y) * 0 + (sin θ / y) * 0 + 0 * 1 = 0 := by
  refine ⟨?_, by ring⟩
  field_simp
  ring
end QOU.Brings.UTContactChirality
