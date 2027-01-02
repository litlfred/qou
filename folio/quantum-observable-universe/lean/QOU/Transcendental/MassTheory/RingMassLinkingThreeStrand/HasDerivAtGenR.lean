import QOU.Observations.RingMassLinkingThreeStrand
import QOU.Nuclear.E0WeightCandidates
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Tactic
import QOU.Core.RingMassLinkingThreeStrand

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `RingMassLinkingThreeStrand`, step 1 of 5: `hasDerivAt_genR`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RingMassLinkingThreeStrand.lean`.

Archimedean step: T3 hasDerivAt_genR
-/

namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
  QOU.QBeta.E0WeightCandidates Matrix

theorem hasDerivAt_genR (l : Letter) (i j : Fin 2) :
    HasDerivAt (fun q => genR q l i j) ((l.sgn : ℝ) * (1 : Matrix (Fin 2) (Fin 2) ℝ) i j) 1 := by
  have hinv : HasDerivAt (fun q : ℝ => q⁻¹) (-1) 1 := by
    simpa using hasDerivAt_inv (one_ne_zero : (1 : ℝ) ≠ 0)
  have hid : HasDerivAt (fun q : ℝ => q) 1 1 := hasDerivAt_id 1
  rcases l with ⟨_ | _, _ | _⟩ <;> fin_cases i <;> fin_cases j <;>
    simp [genR, Letter.sgn, r21a, r21b, inv21]
  all_goals first
    | exact hasDerivAt_const _ _
    | exact hid
    | exact hinv
    | simpa using hinv.neg
    | simpa using hinv.neg.sub (hid.sub hinv)
    | exact hinv.neg.congr_deriv (by norm_num)
    | exact (hinv.neg.sub (hid.sub hinv)).congr_deriv (by norm_num)
    | exact (hinv.neg.sub hid).congr_deriv (by norm_num)
    | exact (hid.sub hinv).congr_deriv (by norm_num)

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
