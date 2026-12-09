/-
  The Temperley–Lieb loop weight at real `q` (audit §14, item 4).

  The TL loop weight is `δ = q + q⁻¹`. In an ordered commutative ring with unit `q : Rˣ`,
  `q · (δ − 2) = (q − 1)²`, so `δ > 2` for every `q > 0` with `q ≠ 1`, including the substrate
  `q₀ ≈ 1.11`. The lattice-to-Virasoro limit of the Temperley–Lieb / XXZ chain (Koo–Saleur;
  Grans-Samuelsson–Jacobsen–Saleur, arXiv 2010.12819) is taken with `q` on the unit circle,
  `|δ| ≤ 2`. At real `q₀` the chain is in the gapped `δ > 2` regime, so that construction does not
  apply there.

  -- Ref: [leitner2026] predicted-spectra
-/
import Mathlib.Tactic

namespace QOU.TLRegime

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Cleared loop-weight identity `q · (q + q⁻¹ − 2) = (q − 1)²` over `[CommRing R]`. -/
theorem loop_weight_sub_two (q : Rˣ) :
    (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) = ((q : R) - 1) ^ 2 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination hq

/-- **The loop weight exceeds 2 at every positive unit `q > 0`, `q ≠ 1`.** -/
theorem loop_weight_gt_two (q : Rˣ) (hq : (0 : R) < (q : R)) (h1 : (q : R) ≠ 1) :
    (2 : R) < (q : R) + ((q⁻¹ : Rˣ) : R) := by
  have hsub : (q : R) - 1 ≠ 0 := sub_ne_zero.mpr h1
  have hsq : (0 : R) < ((q : R) - 1) ^ 2 := sq_pos_of_ne_zero hsub
  have hmul : (0 : R) < (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) := by
    rw [loop_weight_sub_two q]
    exact hsq
  have hdiff : (0 : R) < (q : R) + ((q⁻¹ : Rˣ) : R) - 2 :=
    (mul_pos_iff_of_pos_left hq).mp hmul
  linarith

end QOU.TLRegime
