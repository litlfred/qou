import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# A preformation probability cannot shorten an α half-life

In the Gamow picture the half-life with preformation `S` is `T / S`, where `T`
is the barrier (WKB) half-life. A preformation probability satisfies
`0 < S ≤ 1`. So it can only lengthen the half-life.

* `le_div_preformation`: `T ≤ T / S`.
* `preformation_cannot_close_of_lt`: if the barrier half-life already exceeds
  the reference half-life `Tref`, no admissible `S` reaches `Tref`. The
  discrepancy must then come from the barrier side (`Q`, radius, deformation)
  rather than from preformation.

Pure order algebra over an ordered commutative ring, division by units; no measured values appear. The
numerical partition of the emitters lives in
`computations/probes/alpha_preformation_bound/`.
-/

namespace QOU.Nuclear.AlphaPreformationBound

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The inverse of a positive unit is positive. -/
theorem inverse_pos_of_pos {S : R} (hS0 : 0 < S) (hSu : IsUnit S) : 0 < Ring.inverse S :=
  pos_of_mul_pos_right (by rw [Ring.mul_inverse_cancel _ hSu]; exact one_pos) hS0.le

/-- Division by the preformation `S` is multiplication by its inverse; `S` is a unit
(over an ordered field every `S > 0` is one). -/
theorem le_div_preformation {T S : R} (hT : 0 ≤ T) (hS0 : 0 < S) (hS1 : S ≤ 1)
    (hSu : IsUnit S) : T ≤ T * Ring.inverse S := by
  have hi := inverse_pos_of_pos hS0 hSu
  have hSi := Ring.mul_inverse_cancel _ hSu
  have e : T * Ring.inverse S - T = T * Ring.inverse S * (1 - S) := by
    linear_combination T * hSi
  have : 0 ≤ T * Ring.inverse S * (1 - S) :=
    mul_nonneg (mul_nonneg hT hi.le) (sub_nonneg.2 hS1)
  linarith

theorem preformation_cannot_close_of_lt {T S Tref : R} (hT : 0 ≤ T) (hS0 : 0 < S)
    (hS1 : S ≤ 1) (hSu : IsUnit S) (hlt : Tref < T) : Tref < T * Ring.inverse S :=
  lt_of_lt_of_le hlt (le_div_preformation hT hS0 hS1 hSu)

theorem preformation_ne_of_lt {T S Tref : R} (hT : 0 ≤ T) (hS0 : 0 < S)
    (hS1 : S ≤ 1) (hSu : IsUnit S) (hlt : Tref < T) : T * Ring.inverse S ≠ Tref :=
  ne_of_gt (preformation_cannot_close_of_lt hT hS0 hS1 hSu hlt)

/-- When the barrier half-life is too short, the preformation that closes the
gap is `S = T / Tref`, and it is admissible. -/
theorem required_preformation_admissible {T Tref : R} (hT : 0 < T) (hle : T ≤ Tref)
    (hTu : IsUnit T) (hTrefu : IsUnit Tref) :
    0 < T * Ring.inverse Tref ∧ T * Ring.inverse Tref ≤ 1 ∧
      T * Ring.inverse (T * Ring.inverse Tref) = Tref := by
  have hTref : 0 < Tref := lt_of_lt_of_le hT hle
  have hi := inverse_pos_of_pos hTref hTrefu
  have hTi := Ring.mul_inverse_cancel _ hTrefu
  have hx : IsUnit (T * Ring.inverse Tref) := hTu.mul hTrefu.ringInverse
  refine ⟨mul_pos hT hi, ?_, ?_⟩
  · have e : 1 - T * Ring.inverse Tref = Ring.inverse Tref * (Tref - T) := by
      linear_combination -hTi
    have : 0 ≤ Ring.inverse Tref * (Tref - T) := mul_nonneg hi.le (sub_nonneg.2 hle)
    linarith
  · apply hx.mul_right_cancel
    have hxi := Ring.inverse_mul_cancel _ hx
    linear_combination T * hxi - T * hTi

end QOU.Nuclear.AlphaPreformationBound
