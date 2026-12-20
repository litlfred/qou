import QOU.Transcendental.BringsSurface.BringUTContactChirality.ReebPositivelyTransverse
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!
# `BringUTContactChirality`, step 4 of 7: `contact_orientations_opposite`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contact_orientations_opposite
-/

namespace QOU.Brings.UTContactChirality
open Real

/-! ## 5. The OTHER Reeb flow: the fibre rotation orients UT(Σ₄) the opposite way

`UT(Σ)` carries a second canonical contact form, the Levi-Civita connection form
`η = dθ + dx/y` (the geodesic spray is `η`-horizontal). Its Reeb field is the fibre rotation
`∂_θ`, the Seifert circle action and the Sasakian Reeb field of the cone's link: the "vertical"
direction the corpus's `fermion-boson-knot-link-proof` has strands wind around. Then:

* `η ∧ dη = +(1/y²) dx ∧ dy ∧ dθ` (`fibre_contact_volume_coeff`), the **opposite** sign to
  `α ∧ dα = −(1/y²) dx ∧ dy ∧ dθ` (`contact_orientations_opposite`);
* `η(R) = 0` and `α(∂_θ) = 0` (`legendrian_duality`): each flow is Legendrian for the
  other's contact structure.

**So "strands follow the Reeb flow" names two different flows with OPPOSITE chirality.** Which
one the particle strands follow is a modelling decision; §4's derivation holds for geodesic
strands, and the same argument with `η` gives the mirror answer for fibre strands. -/

/-- **The two canonical contact forms orient `UT(Σ)` oppositely.** -/
theorem contact_orientations_opposite (y θ : ℝ) (hy : y ≠ 0) :
    (cos θ / y) * (0 - cos θ / y) - (sin θ / y) * (0 - -(sin θ / y))
      = -((1 / y) * 0 - 0 * 0 + 1 * (0 - (-(1 / y ^ 2)))) := by
  have h := contact_volume_coeff (y := y) (sin_sq_add_cos_sq θ)
  simp only [Ring.inverse_eq_inv] at h
  have h2 := fibre_contact_volume_coeff y
  simp only [Ring.inverse_eq_inv] at h2
  rw [one_div, one_div, h2]; simp only [div_eq_mul_inv]; rw [h]; ring
end QOU.Brings.UTContactChirality
