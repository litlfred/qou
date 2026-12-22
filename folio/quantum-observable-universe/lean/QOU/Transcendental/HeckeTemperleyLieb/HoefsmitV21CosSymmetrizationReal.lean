import HeckeTemperleyLieb.HoefsmitV21CosSymmetrization
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# Archimedean Specialisation of `HoefsmitV21CosSymmetrization`

Instantiates the root-parameterised algebraic `HoefsmitV21CosSymmetrization`
identities over `ℝ` with `b = Real.sqrt (hoefsmit_b_sq q)` and trigonometric
`Real.cos` / `Real.arccos` eigenphases.

Archimedean step: T2 eigenphase_forced_real (the eigenphase `arccos`; the root `b` is `√` of a nonnegative polynomial).

Archimedean step: T3 `hoefsmitBReal_sq`. The remaining 2 statement(s) of this file are one per module in the `HoefsmitV21CosSymmetrizationReal/` chain; import `QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal.EigenphaseForcedReal` for all of them.

-/

namespace QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal

open QOU.BraidKnot

/-- Nonnegativity of `hoefsmit_b_sq q` for nonzero `q : ℝ`. -/
lemma hoefsmit_b_sq_nonneg (q : ℝ) (hq : q ≠ 0) :
    0 ≤ hoefsmit_b_sq q := by
  rw [hoefsmit_b_sq_closed_form q hq.isUnit (by positivity : q ^ 2 + 1 ≠ 0).isUnit,
    Ring.inverse_eq_inv']
  positivity

/-- Archimedean positive coupling root `Real.sqrt (hoefsmit_b_sq q)`. -/
noncomputable def hoefsmitBReal (q : ℝ) : ℝ :=
  Real.sqrt (hoefsmit_b_sq q)

/-- `hoefsmitBReal q` satisfies `b² = hoefsmit_b_sq q`. -/
lemma hoefsmitBReal_sq (q : ℝ) (hq : q ≠ 0) :
    (hoefsmitBReal q) ^ 2 = hoefsmit_b_sq q :=
  Real.sq_sqrt (hoefsmit_b_sq_nonneg q hq)

/-- Archimedean `σ_1` matrix instantiated at `hoefsmitBReal q`. -/
noncomputable def hoefsmit_sigma1_real (q : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  hoefsmit_sigma1 q (hoefsmitBReal q)


end QOU.Transcendental.HeckeTemperleyLieb.HoefsmitV21CosSymmetrizationReal
