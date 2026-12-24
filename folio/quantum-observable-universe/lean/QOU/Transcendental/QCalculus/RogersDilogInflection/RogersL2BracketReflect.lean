import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# `RogersDilogInflection`, step 1 of 3: `rogersL2Bracket_reflect`

Split from `QOU.Transcendental.QCalculus.RogersDilogInflection` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RogersDilogInflection.lean`.

Archimedean step: T1 rogersL2Bracket_reflect
-/

namespace QOU.MassTheory

open Real

/-- The **elementary closed form of the Rogers-dilogarithm second derivative**
`L''(z) = −½·( log z / (1−z)² − log(1−z) / z² )`.  (Only the elementary derivative
`Li₂'(z) = −log(1−z)/z` is used to obtain this form; no `Li₂` value is needed.)
-- Ref: [hakimoglu-brown2025] https://arxiv.org/abs/2506.10206 (Rogers L-function, eq. 4) -/
noncomputable def rogersL2 (z : ℝ) : ℝ :=
  -(1 / 2) * (Real.log z / (1 - z) ^ 2 - Real.log (1 - z) / z ^ 2)

/-- The defining bracket of `rogersL2`, isolated for the antisymmetry statement. -/
noncomputable def rogersL2Bracket (z : ℝ) : ℝ :=
  Real.log z / (1 - z) ^ 2 - Real.log (1 - z) / z ^ 2

/-- **Abel-reflection antisymmetry.** The bracket flips sign under `z ↦ 1−z`. This is the structural
reason for the inflection: `z = 1/2` is the reflection's fixed point. -/
theorem rogersL2Bracket_reflect (z : ℝ) :
    rogersL2Bracket (1 - z) = - rogersL2Bracket z := by
  unfold rogersL2Bracket
  have h : (1 : ℝ) - (1 - z) = z := by ring
  rw [h]
  ring

end QOU.MassTheory
