import Mathlib.Tactic
import QOU.StandardModel.GenerationLabelConditional

/-!
# Hypothesis class bundling the generation-label premises (no instance)

Audit `docs/audits/2026-12-05-generation-label-on-su2-bring-pair.md`, addenda 7-10.
`GenerationLabelPremise` collects what the conditional reading assumes:
a Prym 3-torsion class `L` that is S4-sign-invariant, and two signs, the handedness of ℝ³ and the
sign of `L`. Its cycle direction is their product. It carries content (a nonzero class on the A4 line,
two units of `ZMod 3`), has **no instance**, and nothing here derives `L`, a handedness, or a physical
generation. Not wired to any scorecard.
-/

namespace QOU.StandardModel.GenerationLabelHypothesisBundle

open QOU.StandardModel.BringPrymRiemannRochGenerations
open QOU.StandardModel.GenerationLabelConditional

/-- HYPOTHESIS CLASS (no instance). -/
class GenerationLabelPremise : Type where
  /-- The Prym 3-torsion class `L` in `D = V_std(F₃) ⊗ sgn`. -/
  classL : BringStdF3
  classL_ne_zero : classL ≠ 0
  /-- S4-sign-invariance of `L` (premise, not derived; restates the N37 sign question). -/
  s4_sign : S4SignInvariant classL
  /-- Handedness of `ℝ³ = Im ℍ`, as a sign in `ZMod 3`. -/
  handedness : ZMod 3
  handedness_sign : handedness = 1 ∨ handedness = -1

namespace GenerationLabelPremise

variable (P : GenerationLabelPremise)

/-- The sign of `L`: its first coordinate, a nonzero element of `ZMod 3`. -/
noncomputable def signL : ZMod 3 := (P.classL.1 0)

/-- Direction of the Z3 cycle: handedness times the sign of `L`. -/
noncomputable def cycleDirection : ZMod 3 := P.handedness * P.signL

theorem signL_ne_zero : P.signL ≠ 0 := by
  obtain ⟨a, ha0, ha⟩ := s4SignInvariant_nonzero_coeff P.classL P.classL_ne_zero P.s4_sign
  have : P.signL = a := by
    unfold signL; rw [ha]; rfl
  rw [this]; exact ha0

theorem signL_sq : P.signL * P.signL = 1 := by
  have h := P.signL_ne_zero
  generalize P.signL = s at h
  revert s; decide

theorem handedness_sq : P.handedness * P.handedness = 1 := by
  rcases P.handedness_sign with h | h <;> rw [h] <;> decide

/-- The cycle direction is again a sign. -/
theorem cycleDirection_sq : P.cycleDirection * P.cycleDirection = 1 := by
  unfold cycleDirection
  calc P.handedness * P.signL * (P.handedness * P.signL)
      = (P.handedness * P.handedness) * (P.signL * P.signL) := by ring
    _ = 1 := by rw [P.handedness_sq, P.signL_sq, one_mul]

end GenerationLabelPremise

end QOU.StandardModel.GenerationLabelHypothesisBundle
