import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Cast.Order

/-!
# The fibre linking residue of `UT(Σ₄)` and its chirality

`H₁(UT(Σ₄)) ≅ ℤ⁸ ⊕ ℤ/6` with the fibre generating `ℤ/6`, so two fibres have a linking
number in `ℚ/ℤ`, `lk(f, f) = −1/e` for the Seifert Euler number `e`
(`fibreLinkingResidue`). With `e = −6` (the fibre orientation) the residue is `1/6`; reversing
the orientation sends `e ↦ 6` and the residue to `−1/6`, the canonical residue of the
geodesic ruling (`canonicalResidue`). Both residues are **chiral**: a residue and its
orientation-reverse differ by a non-integer, so they are different points of `ℚ/ℤ`
(`fibre_linking_residue_chiral`, `geodesic_residue_chiral`, `canonicalResidue_chiral`).

These are statements about rational numbers. They were moved out of
`QOU/Transcendental/BringsSurface/BringUTContactChirality.lean` (strangler ratchet
`transcendental-per-theorem`), where the contact-geometric reading (the Liouville form
`α`, the connection form `η`, the owner rulings of 2026-10-12) stays; names and namespace
are unchanged.

-- Ref: Seifert-fibred spaces, `H₁` and the torsion linking form: Scott, *The geometries of
   3-manifolds* (1983), §3; bean qou-jfx8.
-/

namespace QOU.Brings.UTContactChirality

/-- The torsion linking residue of the fibre class: `−1/e`. -/
def fibreLinkingResidue (e : ℚ) : ℚ := -1 / e

/-- The canonical fibre linking residue under the 2026-10-12 geodesic ruling: `−1/6`. -/
def canonicalResidue : ℚ := fibreLinkingResidue 6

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
