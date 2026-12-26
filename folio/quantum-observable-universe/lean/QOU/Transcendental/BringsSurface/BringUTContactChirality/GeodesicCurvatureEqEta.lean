import QOU.Transcendental.BringsSurface.BringUTContactChirality.LegendrianDuality
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm
import QOU.BringsSurface.BringUTContactResidue

/-!
# `BringUTContactChirality`, step 6 of 7: `geodesic_curvature_eq_eta`

Split from `QOU.Transcendental.BringsSurface.BringUTContactChirality` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 geodesic_curvature_eq_eta
-/

namespace QOU.Brings.UTContactChirality
open Real

/-! ## 6. Owner ruling 2026-10-12 (SUPERSEDED in its orientation by §9): particle strands follow the FIBRE Reeb flow

Verbatim: *"2 fibre"* (choice between the geodesic flow, Reeb of `α`, and the fibre rotation,
Reeb of `η`; bean `qou-jfx8`). Consequences, all stated for the fibre reading:

* **The orientation is fixed by the fibre line field alone.** Reversing the fibre direction
  (`η ↦ −η`) leaves `η ∧ dη` unchanged (`eta_volume_neg_invariant`), so no choice of fibre
  direction enters. The orientation is `+dx ∧ dy ∧ dθ`: complex orientation of the base,
  counter-clockwise fibre. In that orientation `e(UT(Σ₄)) = χ(Σ₄) = −6`, which is
  `bring_link_euler`.
* **Fibre strands are positively transverse to `ker η`** (`fibre_positively_transverse`).
* **The chiral invariant of fibre strands is the torsion linking residue of the fibre class.**
  `H₁(UT(Σ₄)) ≅ ℤ⁸ ⊕ ℤ/6`, with the fibre generating `ℤ/6`, so two fibres have a linking number
  defined in `ℚ/ℤ`, namely `lk(f, f) = −1/e = 1/6 mod 1`. The sign convention is the one making the
  Hopf fibration (`e = −1`) link `+1`. Reversing the orientation sends `1/6 ↦ −1/6 ≡ 5/6`, and
  `1/6 ≢ −1/6 (mod 1)` (`fibre_linking_residue_chiral`). So the residue detects the orientation,
  i.e. the chirality, of every fibre strand pair.

What the residue does NOT give: a sign for an individual crossing. It lives in `ℚ/ℤ`, not `ℚ`,
because the base has genus 4; "positive" is not defined mod 1. It distinguishes the two
chiralities. It does not by itself say which of `σ` or `σ⁻¹` an energy prefers; that needs an
energy that depends on the residue (`SegmentCollisionDatum` Part G).

-- Ref: Seifert-fibred spaces, `H₁` and the torsion linking form: Scott (1983) §3; Hopf link
   sign convention as in `BringConeLinkEulerNumber.hopf_link_euler`. -/

/-! The torsion linking residue of the fibre class, `fibreLinkingResidue e = −1/e`, and its
chirality are in `QOU.BringsSurface.BringUTContactResidue` (statements over `ℚ`). -/

/-! ## 8. Owner refinement 2026-10-12: free strands follow geodesics; the convolution adds fibre rotation

Verbatim: *"geodesic is for a single braid. two braids coming in want to adhere to their geodesic,
however the knot-convolution operator #, changes this."* So a free strand moves along the geodesic
spray `X`, and during a convolution its velocity is `X + κ V` with `V = ∂_θ` the fibre rotation.

* `geodesic_curvature_eq_eta`: `η(X + κV) = κ`, i.e. the connection form measures the departure
  from the geodesic, which is the geodesic curvature of the projected curve. Free strands
  (`κ = 0`) are `η`-horizontal.
* `unit_speed_alpha`: `α(X + κV) = 1` for every `κ`. Free or interacting, every strand stays
  POSITIVELY transverse to `ker α`. By contrast `η(X + κV) = κ` changes sign with the turning
  direction, so `η` cannot orient crossings consistently.

**Consequence, flagged for the owner.** Under this refinement the ambient orientation fixed by the
strands' transversality is `α ∧ dα` (§1, the geodesic one). Its fibre linking residue is `−1/6`
(§7), the mirror of the `+1/6` recorded under the 2026-10-12 "fibre" ruling (§6). The fibre flow
enters as the convolution's TURNING (`κ`; one half twist turns the relative direction by `π`,
`ConvolutionFlowFibre.lean`), not as the strands' own direction. Which orientation is canonical is
the owner's call; this file records both. -/

/-- **The connection form is the geodesic curvature**: `η(X + κV) = κ`. -/
theorem geodesic_curvature_eq_eta (y θ κ : ℝ) (hy : y ≠ 0) :
    (1 / y) * (y * cos θ) + 0 * (y * sin θ) + 1 * (-cos θ + κ) = κ := by
  field_simp; ring

/-! **Unit speed is preserved**: `α(X + κV) = 1`, so every strand stays positively transverse. -/
export QOU.Core.UTContactForm (unit_speed_alpha)

/-! ## 9. 🟧 Owner ruling 2026-10-12 (final): the GEODESIC orientation is canonical, `ℓ = −1/6`

Owner pick, after §8: "Geodesic α, ℓ = −1/6". Free strands follow geodesics; the
knot-convolution operator adds fibre turning (`κ = η(velocity)`); crossings are oriented by
`α ∧ dα`, the orientation in which every strand is positively transverse. The canonical fibre
linking residue is therefore `−1/6 ∈ ℚ/ℤ` (`canonicalResidue`). It is chiral
(`canonicalResidue_chiral`, i.e. `geodesic_residue_chiral`). §6's `+1/6` is its mirror, kept as the
record of the superseded orientation. -/

/-! The canonical residue `canonicalResidue = fibreLinkingResidue 6 = −1/6` is defined in
`QOU.BringsSurface.BringUTContactResidue`. -/
end QOU.Brings.UTContactChirality
