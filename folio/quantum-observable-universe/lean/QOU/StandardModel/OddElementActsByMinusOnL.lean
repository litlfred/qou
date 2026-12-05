import Mathlib.Tactic
import QOU.StandardModel.BringPrymRiemannRochGenerations

/-!
# An odd element of S4 acts by −1 on the A4-fixed Prym classes ±L

Computed fact for audit addendum 10 (Dirac-thread request): on the A4 line
`(a,a,a,a,2a)` of the sign-twisted module `D = V_std(F₃) ⊗ sgn`, an element
`σ ∈ S₄` (fixing index 4) acts by `sgn σ`. In particular odd elements act by `−1`
(exchanging `L` and `−L`) and even ones trivially. Scope: S4 = stabiliser of one point,
not all of S5 (an odd element outside S4 is not covered).
-/

namespace QOU.StandardModel.OddElementActsByMinusOnL

open QOU.StandardModel.BringPrymRiemannRochGenerations

theorem acts_by_sign_on_A4_line (v : BringStdF3)
    (hv : ∃ a : ZMod 3, v.1 = ![a, a, a, a, 2 * a])
    (σ : Equiv.Perm (Fin 5)) (h4 : σ 4 = 4) :
    permActAltF3 σ v = permSignZMod3 σ • v := by
  have := (bringAltF3_stabilizer_subspaces.2.1 v).2 hv
  exact this σ h4

theorem odd_acts_by_neg_one (v : BringStdF3)
    (hv : ∃ a : ZMod 3, v.1 = ![a, a, a, a, 2 * a])
    (σ : Equiv.Perm (Fin 5)) (h4 : σ 4 = 4) (hodd : Equiv.Perm.sign σ = -1) :
    permActAltF3 σ v = -v := by
  rw [acts_by_sign_on_A4_line v hv σ h4]
  simp only [permSignZMod3, hodd]
  norm_num
  exact neg_one_smul (ZMod 3) v

end QOU.StandardModel.OddElementActsByMinusOnL
