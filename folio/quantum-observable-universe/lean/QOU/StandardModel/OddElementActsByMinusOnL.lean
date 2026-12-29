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

namespace QOU.StandardModel.OddElementActsByMinusOnL

open QOU.StandardModel.BringPrymRiemannRochGenerations

/-- The line vector with `2a` at index `j` and `a` elsewhere (the fixed line of the A4
stabilising `j`); at `j = 4` this is `(a,a,a,a,2a)`. -/
def Lvec (j : Fin 5) (a : ZMod 3) : Fin 5 → ZMod 3 := fun i => if i = j then 2 * a else a

/-- All of S5, not only S4: `σ` carries the line of the A4 stabilising `j` to the line of the A4
stabilising `σ j`, with the scalar multiplied by `sgn σ`. So an odd `σ` outside S4 exchanges the
5 conjugate A4 lines and sends `L` to `−(line of σ j)`; it acts by `−1` on `±L` only if `σ j = j`. -/
theorem sigma_carries_Lvec (σ : Equiv.Perm (Fin 5)) (j : Fin 5) (a : ZMod 3) :
    (fun i => permSignZMod3 σ * (permVec σ (Lvec j a)) i) = Lvec (σ j) (permSignZMod3 σ * a) := by
  funext i
  simp only [permVec, Lvec]
  by_cases h : i = σ j
  · have : σ⁻¹ i = j := by rw [h]; simp
    simp [h, this]; ring
  · have : σ⁻¹ i ≠ j := fun h' => h (by rw [← h']; simp)
    have this' : σ.symm i ≠ j := this
    simp [h, this']

end QOU.StandardModel.OddElementActsByMinusOnL
