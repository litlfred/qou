/-
# How much of the scored `Q_β` comes from the selected word

Bean `qou-99qc`, `qou-ales`; owner 2026-11-21 ("Ok" to option 3: derive the T³ weight split
behind the D1 = A cell from the selection rule).

## What is proved (generic `[CommRing R]` with unit `q : Rˣ`, no `ℝ`, no `sorry`)

* `trW_V3_eq`: `-P(q) = q⁶ · (3 − h⁴ · [3]_q)`, `h = q − q⁻¹`, `[3]_q = q² + 1 + q⁻²`.
* `epsFlavour_V3_word_share`: `(q²−1)P(q)(q + q⁻¹)³ = −h(3 − h⁴[3]_q) · q⁴(q²+1)³`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.Ring

namespace QOU.QBeta.FlavourSplitWordShare

variable {R : Type*} [CommRing R]

/-- The polynomial of `FlavourWeightSplit.epsFlavour_V3_eq`. -/
def P (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

theorem trW_V3_eq (q : Rˣ) :
    -P (q : R) =
      (q : R) ^ 6 *
        (3 - ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2)) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  calc
    -P (q : R)
        = 3 * (q : R) ^ 6 - ((q : R) ^ 2 - 1) ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
          unfold P; ring
    _ = 3 * (q : R) ^ 6 - ((q : R) ^ 2 - (q : R) * ((q⁻¹ : Rˣ) : R)) ^ 4 *
          ((q : R) ^ 4 + (q : R) ^ 2 + ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2) := by
          rw [hq]; ring
    _ = (q : R) ^ 6 *
          (3 - ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2)) := by
          ring

theorem epsFlavour_V3_word_share (q : Rˣ) :
    ((q : R) ^ 2 - 1) * P (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 3 =
      -((q : R) - ((q⁻¹ : Rˣ) : R)) *
        (3 - ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 4 * ((q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2)) *
        ((q : R) ^ 4 * ((q : R) ^ 2 + 1) ^ 3) := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hP : P (q : R) = -(-P (q : R)) := by ring
  have hadd : (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 + 1 := by
    calc
      (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 + (q : R) * ((q⁻¹ : Rˣ) : R) := by ring
      _ = (q : R) ^ 2 + 1 := by rw [hq]
  have hsub : (q : R) * ((q : R) - ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 - 1 := by
    calc
      (q : R) * ((q : R) - ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 - (q : R) * ((q⁻¹ : Rˣ) : R) := by ring
      _ = (q : R) ^ 2 - 1 := by rw [hq]
  rw [hP, trW_V3_eq q, ← hadd, ← hsub]
  ring

end QOU.QBeta.FlavourSplitWordShare
