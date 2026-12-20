import QOU.Transcendental.BringsSurface.BringUTContactChirality.IotaPullbackAlpha
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!
# `BringUTContactChirality`, step 2 of 7: `reeb_contraction_zero`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reeb_contraction_zero
-/

namespace QOU.Brings.UTContactChirality
open Real

/-! ## 4. The geodesic spray is the Reeb field, and Reeb strands are positively transverse

The unit-speed geodesic spray on the upper half-plane (metric `(dx² + dy²)/y²`) is
`R = y cos θ ∂ₓ + y sin θ ∂_y − cos θ ∂_θ`. It is the Reeb field of `α`: `α(R) = 1`
(`reeb_alpha_eq_one`) and `ι_R dα = 0` (`reeb_contraction_zero`, with the components of `dα`
entered by hand: `dα_{xy} = cos θ / y²`, `dα_{xθ} = sin θ / y`, `dα_{yθ} = −cos θ / y`; checked
symbolically in `ut_contact_orientation_probe.py`).

**Consequence (the one bit, removed).** A strand that follows the Reeb flow has `α > 0` on its
tangent, i.e. it is *positively transverse* to `ξ = ker α`. So `α` alone fixes both the
direction of every strand and the orientation `α ∧ dα` of the ambient manifold, and with them
the sign of every crossing between two such strands (Bennequin: closed braids transverse to a
contact structure have crossing signs measured in the contact orientation). Together with the
corpus's Hecke ↔ skein dictionary (`σ = L₊`, AGENTS.md §7a) and `q₀ > 1`, the preference between
`σ` and `σ⁻¹` at a collision of Reeb strands is **derived**: no convention is left to choose —
**for strands following the GEODESIC Reeb flow.** §5 shows the fibre rotation is a second Reeb
flow with the opposite orientation, so which flow the strands follow is itself the decision.

What this rests on, stated rather than hidden: the owner's picture that particle strands follow
the Reeb (geodesic) flow of `UT(Σ₄)`. That is the framework's modelling input, not a theorem here.

-- Ref: Bennequin, *Entrelacements et équations de Pfaff* (1983); Geiges, *An Introduction to
   Contact Topology*, §1.5 (geodesic flow as Reeb flow). -/

/-! **`α(R) = 1`** for the geodesic spray `R = (y cos θ, y sin θ, −cos θ)`. Algebraic, in
`QOU.Core.UTContactForm` (any commutative ring, any `(c, s)` with `s² + c² = 1`). -/
export QOU.Core.UTContactForm (reeb_alpha_eq_one)

/-- **`ι_R dα = 0`**: the three components `Σᵢ Rⁱ dα_{ij}` vanish. -/
theorem reeb_contraction_zero (y θ : ℝ) (hy : y ≠ 0) :
    (y * sin θ) * (-(cos θ / y ^ 2)) + (-cos θ) * (-(sin θ / y)) = 0 ∧
    (y * cos θ) * (cos θ / y ^ 2) + (-cos θ) * (cos θ / y) = 0 ∧
    (y * cos θ) * (sin θ / y) + (y * sin θ) * (-(cos θ / y)) = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring
end QOU.Brings.UTContactChirality
