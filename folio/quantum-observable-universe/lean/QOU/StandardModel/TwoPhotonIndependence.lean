import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.NoZeroSMulDivisors.Basic

set_option autoImplicit false

namespace QOU.TwoPhotonExponent

open Matrix

variable {R : Type*} [CommRing R]

/-- The vertex in the faithful representation: trivial summand `1` plus the 2-dim block, where
`V` has characteristic polynomial `x² + s x + 1`, `s = 1 + t`, `t = h²`. -/
def Vmodel (s : R) : Matrix (Fin 3) (Fin 3) R := !![1, 0, 0; 0, 0, -1; 0, 1, -s]

theorem vmodel_li [IsDomain R] (s : R) (hs : (2 : R) + s ≠ 0) :
    LinearIndependent R ![(1 : Matrix (Fin 3) (Fin 3) R), Vmodel s, Vmodel s ^ 2] := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at hg
  have hsq : Vmodel s ^ 2 = !![1, 0, 0; 0, -1, s; 0, -s, s ^ 2 - 1] := by
    rw [pow_two]; unfold Vmodel
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  rw [hsq] at hg
  have e00 := congrFun (congrFun hg 0) 0
  have e11 := congrFun (congrFun hg 1) 1
  have e21 := congrFun (congrFun hg 2) 1
  simp [Vmodel] at e00 e11 e21
  have hc : g 2 * (2 + s) = 0 := by linear_combination e00 - e11 - e21
  have h2 : g 2 = 0 := by
    rcases mul_eq_zero.mp hc with h | h
    · exact h
    · exact absurd h hs
  have h0 : g 0 = 0 := by rw [h2] at e11; linear_combination e11
  have h1 : g 1 = 0 := by rw [h2] at e21; linear_combination e21
  intro i; fin_cases i <;> simpa

/-- Linear independence of `1, V, V²` from a representation in which `V` maps to the model:
the pullback of a linearly independent family along an algebra map. -/
theorem li_of_rep {A : Type*} [Ring A] [Algebra R A] [IsDomain R] {V : A} (s : R)
    (hs : (2 : R) + s ≠ 0)
    (φ : A →ₐ[R] Matrix (Fin 3) (Fin 3) R) (hφ : φ V = Vmodel s) :
    LinearIndependent R ![(1 : A), V, V ^ 2] := by
  have h := vmodel_li s hs
  refine LinearIndependent.of_comp φ.toLinearMap ?_
  have : (φ.toLinearMap ∘ ![(1 : A), V, V ^ 2]) = ![(1 : Matrix (Fin 3) (Fin 3) R), Vmodel s, Vmodel s ^ 2] := by
    ext i : 1
    fin_cases i <;> simp [hφ]
  rw [this]; exact h

end QOU.TwoPhotonExponent
