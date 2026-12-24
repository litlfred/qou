/-
# UT(Σ₄) is canonically oriented and chiral; conjugation is a strict contactomorphism

Owner, 2026-10-12: option 1 ("bar involution = conjugation") only if it can be derived (bean
`qou-jfx8`). `BringConjugationChirality.lean` showed that on `UT(Σ₄)` (where the corpus puts the
Reeb flow) the natural lift of complex conjugation `ι` preserves orientation, so it cannot be
the `σ ↔ σ⁻¹` swap there. This file states what DOES fix the chirality on `UT(Σ₄)`.

## 1. The geodesic flow fixes the orientation

On the upper half-plane with unit tangent vectors `(x, y, θ)`, the Liouville (contact) form
of the geodesic flow is `α = (cos θ dx + sin θ dy)/y`, whose Reeb field is the geodesic
spray. Then

    α ∧ dα = −(1/y²) dx ∧ dy ∧ dθ,

nowhere zero (`contact_volume_coeff`). So `α ∧ dα` is a canonical volume form on `UT(Σ₄)`
(it descends, being `PSL₂ℝ`-invariant), and it orients `UT(Σ₄)` with **no choice made**. Note the
sign: it is the *opposite* of the orientation `dx ∧ dy ∧ dθ` built from the complex
orientation of the base and the counter-clockwise fibre. This matches
`BringConeLinkEulerNumber.lean`, which identifies the cone's link with `UT(Σ₄)`
"orientation reversed". (Matching signs of two conventions is recorded, not proved here.)

## 2. Conjugation preserves the contact form itself

In the upper half-plane, conjugation is `z ↦ −z̄`, i.e. `(x, y) ↦ (−x, y)`, and its differential
sends `θ ↦ π − θ`. The pullback of `α` is `α` (`iota_pullback_alpha`), so `ι` lifts to a
**strict contactomorphism**, commuting with the Reeb (geodesic) flow, with Jacobian
determinant `+1` (`iota_lift_det`). More generally `α` is built from the metric alone
(`α_v(ξ) = ⟨v, dπ ξ⟩`), so the lift of EVERY isometry, orientation-reversing ones included,
preserves it; the lemma checks the reflection `z ↦ −z̄` as the instance. Conjugation is a symmetry of the whole Reeb structure; it
cannot carry chirality.

## 3. UT(Σ₄) has no fibre-preserving orientation reversal

Reversing orientation negates the Seifert Euler number. The link has Euler number `−6 ≠ 0`
(`bring_link_euler`), so `e ≠ −e` (`bring_link_chiral`). Hence no orientation-reversing,
fibre-preserving self-map exists. (For Seifert spaces with `SL̃₂` geometry every
self-homeomorphism is isotopic to a fibre-preserving one; that is a citation, not proved here.)
**UT(Σ₄) is a chiral 3-manifold.**

## What this derives, and the one bit left

On an oriented 3-manifold, the skein/Hecke relation at `q` with orientation `o` is the relation
at `q⁻¹` with orientation `−o`, and links go to mirrors: the only symmetry is the JOINT one
(orientation reversal, `q ↦ q⁻¹`). On `UT(Σ₄)` the orientation is canonical (§1) and cannot be
reversed (§3), and conjugation does not touch it (§2). So once `q₀ > 1` is fixed (CAL-2), the
preference between `σ` and `σ⁻¹` is determined. What remains is a single **global** sign
convention, "a positive crossing is positive for `α ∧ dα`", not a per-collision choice. That bit
is equivalent to `q₀ > 1` versus `q₀ < 1`, which the framework has already spent. It is a
convention to record, not a parameter to fit. **§4 below removes even that bit** for strands that
follow the Reeb flow: `α` fixes their direction and the ambient orientation together.

The per-collision `ChiralityMatching` class (`letterSign_conj`) has the wrong shape for
`UT(Σ₄)`: chirality there is global, not a property of where on `Σ₄` a collision sits.

§7c: over `ℝ` (trigonometry, orientation signs) and `ℤ` (Euler numbers).

-- Ref: [manuscript] lem:bring-cone-reeb-quaternionic-twist; bean qou-rydq; bean qou-jfx8.
   Geodesic flow as Reeb flow of the Liouville form: standard (Geiges, *An Introduction to
   Contact Topology*, §1.5). Skein modules under orientation reversal: arXiv:1610.04728.
   Seifert manifolds, Euler number and orientation: Scott, *The geometries of 3-manifolds*
   (1983), §3.
-/
import QOU.Transcendental.BringsSurface.BringUTContactChirality.GeodesicCurvatureEqEta
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import BraidKnotOctonion.BringConeLinkEulerNumber
import QOU.Core.UTContactForm

/-!

This file is split into a chain under `BringUTContactChirality/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

-/

namespace QOU.Brings.UTContactChirality
open Real

theorem bring_fibre_linking_residue : fibreLinkingResidue (-6) = 1 / 6 := by
  unfold fibreLinkingResidue; norm_num

/-- **The residue is chiral**: `1/6` and its orientation-reverse `−1/6` differ by a
non-integer, so they are different elements of `ℚ/ℤ`. -/
theorem fibre_linking_residue_chiral :
    ¬ ∃ n : ℤ, fibreLinkingResidue (-6) - (-fibreLinkingResidue (-6)) = n := by
  rintro ⟨n, hn⟩
  rw [bring_fibre_linking_residue] at hn
  have h3 : (3 : ℚ) * n = 1 := by linarith
  have : (3 : ℤ) * n = 1 := by exact_mod_cast h3
  omega

/-! ## 7. Both flows checked side by side (owner, 2026-10-12: "check both flows")

| | fibre flow (Reeb of `η`) — RULED | geodesic flow (Reeb of `α`) |
|---|---|---|
| orientation fixed | `+dx ∧ dy ∧ dθ` | `−dx ∧ dy ∧ dθ` (`contact_orientations_opposite`) |
| Euler number in that orientation | `−6` | `+6` (orientation reversal negates `e`) |
| fibre linking residue `−1/e` | `1/6` | `−1/6 ≡ 5/6` (`geodesic_residue_eq_neg`) |
| chiral (`ℓ ≢ −ℓ` mod 1) | yes | yes (`geodesic_residue_chiral`) |

So BOTH readings make `UT(Σ₄)` chiral, with mirror-image residues: the choice of flow fixes the
SIGN of the chirality, never whether it exists. Part G of `SegmentCollisionDatum` applies to
either, with `ℓ = 1/6` (fibre) or `ℓ = 5/6` (geodesic).

Fit with the corpus (`fermion-boson-knot-link-proof`): there, a 2-component link `T(2, 2k)` has
components with OPPOSITE winding `±1` around the vertical (fibre) direction. Under the fibre
reading this is a strand following the flow and a strand against it, i.e. particle and
antiparticle as oppositely oriented fibre strands, which is consistent. Under the geodesic reading
the vertical winding is not the flow direction at all, and the `±1` has no flow interpretation.
That supports the ruling; it does not prove it. -/

/-- **Geodesic reading**: the orientation is reversed, so `e = +6` and the residue is `−1/6`. -/
theorem geodesic_residue_eq_neg :
    fibreLinkingResidue (-(-6)) = -fibreLinkingResidue (-6) := by
  unfold fibreLinkingResidue; norm_num

/-- **The geodesic residue is chiral too**: `−1/6 ≢ 1/6 (mod 1)`. -/
theorem geodesic_residue_chiral :
    ¬ ∃ n : ℤ, fibreLinkingResidue 6 - (-fibreLinkingResidue 6) = n := by
  rintro ⟨n, hn⟩
  unfold fibreLinkingResidue at hn
  have h3 : (3 : ℚ) * n = -1 := by linarith
  have : (3 : ℤ) * n = -1 := by exact_mod_cast h3
  omega

theorem canonicalResidue_eq : canonicalResidue = -1 / 6 := by
  unfold canonicalResidue fibreLinkingResidue; norm_num

theorem canonicalResidue_chiral :
    ¬ ∃ n : ℤ, canonicalResidue - (-canonicalResidue) = n := geodesic_residue_chiral

end QOU.Brings.UTContactChirality
