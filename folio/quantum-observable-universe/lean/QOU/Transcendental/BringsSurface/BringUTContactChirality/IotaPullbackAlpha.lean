import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!
# `BringUTContactChirality`, step 1 of 7: `iota_pullback_alpha`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 iota_pullback_alpha
-/

namespace QOU.Brings.UTContactChirality

open Real

/-! **`α ∧ dα` is nowhere zero.** With `α = (cos θ dx + sin θ dy)/y`, the coefficient of
`dx ∧ dy ∧ dθ` in `α ∧ dα` is `a_x·(∂_y a_θ − ∂_θ a_y) − a_y·(∂_x a_θ − ∂_θ a_x)`, with
`∂_θ a_y = cos θ / y`, `∂_θ a_x = −sin θ / y` and `a_θ = 0`; it equals `−1/y²`. (The partial
derivatives are entered by hand; `ut_contact_orientation_probe.py` checks them symbolically.)

Both lemmas live in `QOU.Core.UTContactForm`, over any commutative ring (`1/y` as `Ring.inverse y`), for any point `(c, s)` of the unit
circle `s² + c² = 1`; at `c = cos θ`, `s = sin θ` apply them to `sin_sq_add_cos_sq θ`. -/
export QOU.Core.UTContactForm (contact_volume_coeff contact_volume_ne_zero)

/-! `iota_lift_det`, `euler_chiral`, `bring_link_chiral` (integers) live in `QOU.Core.UTContactForm`,
namespace `QOU.Brings.UTContactChirality`. -/

/-- **Conjugation preserves `α`.** Under `(x, y, θ) ↦ (−x, y, π − θ)`, the `dx` coefficient
`cos θ / y` pulls back to `cos (π − θ)·(−1)/y` and the `dy` coefficient `sin θ / y` to
`sin (π − θ)/y`; both are unchanged. -/
theorem iota_pullback_alpha (y θ : ℝ) :
    cos (π - θ) * (-1) / y = cos θ / y ∧ sin (π - θ) / y = sin θ / y := by
  refine ⟨?_, by rw [sin_pi_sub]⟩
  rw [cos_pi_sub]; ring
end QOU.Brings.UTContactChirality
