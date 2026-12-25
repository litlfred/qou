/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import Mathlib.Tactic

/-!
# The flavour cell's unit pole: the ring half

The algebraic half of `QOU.Transcendental.Nuclear.FlavourCellUnitPole` (same namespace, same
declaration name). The class-unit factor `f = q²(q² − 1)/(q⁴ + 1)` splits off the simple zero
`q − 1`: `f = (q − 1)·g` with `g = q²(q + 1)/(q⁴ + 1)`. Over any commutative ring, with
`1/(q⁴ + 1)` read as `Ring.inverse (q⁴ + 1)`, this is a ring identity and needs no hypothesis.
-/

noncomputable section

namespace QOU.Transcendental.Nuclear.FlavourCellUnitPole

variable {R : Type*} [CommRing R]

/-- `f = q²(q² − 1)/(q⁴ + 1)` is `(q − 1)·g` with `g = q²(q + 1)/(q⁴ + 1)`. -/
theorem classUnit_f_eq (q : R) :
    q ^ 2 * (q ^ 2 - 1) * Ring.inverse (q ^ 4 + 1)
      = (q - 1) * (q ^ 2 * (q + 1) * Ring.inverse (q ^ 4 + 1)) := by
  ring

end QOU.Transcendental.Nuclear.FlavourCellUnitPole
