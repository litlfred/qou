import Mathlib.Tactic
import QOU.Core.TwistFillingQuadratic

/-!
# `Q(1, n)` as a real number, and its closed form

Moved out of `QOU.Transcendental.TwistFillingHornPrune` (`Qr`, `Qr_pos`) and
`QOU.Transcendental.TwistFillingNZ` (`Qr_eq`) by the per-theorem strangler (names and
namespaces unchanged): the cast of the rational `nzQ 1 n` and its polynomial closed form.
-/

set_option autoImplicit false

namespace QOU.Transcendental.TwistFillingHornPrune

open QOU.Core.TwistFillingQuadratic

/-- `Q(1, n)` as a real number. -/
noncomputable def Qr (n : ℤ) : ℝ := (nzQ 1 n : ℝ)

theorem Qr_pos (n : ℤ) (hn : n ≠ 0) : 0 < Qr n := by
  unfold Qr
  rw [nzQ_twist n hn]
  unfold qOfCrossing
  push_cast
  positivity

end QOU.Transcendental.TwistFillingHornPrune

namespace QOU.Transcendental.TwistFillingNZ

theorem Qr_eq (n : ℤ) :
    QOU.Transcendental.TwistFillingHornPrune.Qr n = (((4 * n + 1 : ℤ) : ℝ) ^ 2 + 1) / 4 := by
  unfold QOU.Transcendental.TwistFillingHornPrune.Qr QOU.Core.TwistFillingQuadratic.nzQ
  push_cast; ring

end QOU.Transcendental.TwistFillingNZ
