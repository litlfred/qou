import Mathlib.Algebra.Algebra.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.NormNum
import QOU.BraidsAndKnots.HeckeQuantumInvolution

/-! Explicit (2,1) block of the Hecke quantum involution over a field. Generic commutative ring, inverses passed as parameters. Split from QOU.BraidsAndKnots.HeckeQuantumInvolution. -/

namespace QOU.BraidsAndKnots.HeckeQuantumInvolution
open QOU.BraidsAndKnots.HeckeQuantumInvolution

section Block

open Matrix

variable {F : Type*} [CommRing F]

/-- The two-dimensional block (shape `(2,1)`) of `H₃(q)`, `h = q − q⁻¹`. Over a generic commutative
ring, with the inverses `qi = q⁻¹` and `di = (q²+1)⁻¹` supplied as parameters subject to
`q·qi = 1`, `(q²+1)·di = 1` (§7c). -/
def S0 (q qi : F) : Matrix (Fin 2) (Fin 2) F := !![q, 0; 0, -qi]
def S1 (q qi di : F) : Matrix (Fin 2) (Fin 2) F :=
  !![-(qi * di), 1; (q ^ 4 + q ^ 2 + 1) * di ^ 2, q ^ 3 * di]
/-- The intertwiner `J s_i = −s_i⁻¹ J`, unique up to the scalar `t`. -/
def Jb (q t : F) : Matrix (Fin 2) (Fin 2) F :=
  !![0, -((q ^ 2 + 1) ^ 2 * t); (q ^ 4 + q ^ 2 + 1) * t, 0]

variable (q qi di : F) (hqi : q * qi = 1) (hdi : (q ^ 2 + 1) * di = 1)

include hqi hdi in
theorem block_pair : HeckePair (q - qi) (S0 q qi) (S1 q qi di) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

include hqi hdi in
theorem block_J (t : F) :
    Jb q t * S0 q qi = theta (q - qi) (S0 q qi) * Jb q t ∧
    Jb q t * S1 q qi di = theta (q - qi) (S1 q qi di) * Jb q t := by
  constructor <;>
  · ext i j
    fin_cases i <;> fin_cases j <;>
    simp [theta, S0, S1, Jb, Matrix.mul_apply, Fin.sum_univ_two] <;> grind

include hqi hdi in
theorem block_c_cubed :
    (S0 q qi * S1 q qi di) * (S0 q qi * S1 q qi di) * (S0 q qi * S1 q qi di) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> grind

include hqi in
theorem block_c_ne_one [Nontrivial F] : S0 q qi * S1 q qi di ≠ 1 := by
  intro h
  have := congrFun (congrFun h 0) 1
  simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two] at this
  have h0 : (1:F) = 0 := by rw [← hqi, this, zero_mul]
  exact one_ne_zero h0

theorem block_JJ (t : F) :
    Jb q t * Jb q t = (-((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
  simp [Jb, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> ring


end Block

section BlockSemidirect

variable {F : Type*} [CommRing F] [Nontrivial F] (q qi di t : F) (hqi : q * qi = 1)
  (hdi : (q ^ 2 + 1) * di = 1)

include hqi hdi in
/-- **Semidirect structure on the `(2,1)` block.** If `(q²+1)²(q⁴+q²+1) t² = 1` (so `J² = −1`), then
`c = s₀ s₁` and `K = s₀ J` satisfy the dihedral presentation of `S₃`:
`c³ = 1, K² = 1, K c = c⁻¹ K`, with `c ≠ 1` and `c K ≠ K c`. -/
theorem block_semidirect (ht : (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2 = 1) :
    (S0 q qi * S1 q qi di) * (S0 q qi * S1 q qi di) * (S0 q qi * S1 q qi di) = 1 ∧
    (S0 q qi * Jb q t) * (S0 q qi * Jb q t) = 1 ∧
    (S0 q qi * Jb q t) * (S0 q qi * S1 q qi di)
      = ((S0 q qi * S1 q qi di) * (S0 q qi * S1 q qi di)) * (S0 q qi * Jb q t) ∧
    S0 q qi * S1 q qi di ≠ 1 ∧
    ¬ ((S0 q qi * S1 q qi di) * (S0 q qi * Jb q t) = (S0 q qi * Jb q t) * (S0 q qi * S1 q qi di)) := by
  have p := block_pair q qi di hqi hdi
  obtain ⟨j0, j1⟩ := block_J q qi di hqi hdi t
  have hJJ : Jb q t * Jb q t = -1 := by
    rw [block_JJ q t]
    have : -((q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * t ^ 2) = -1 := by rw [ht]
    rw [this]; simp
  have hc3 := block_c_cubed q qi di hqi hdi
  obtain ⟨hK, hKc⟩ := dihedral_relations p j0 j1 hJJ hc3
  refine ⟨hc3, hK, hKc, block_c_ne_one q qi di hqi, ?_⟩
  exact noncommute_of_c_ne_one (u := 1) isUnit_one hc3 (block_c_ne_one q qi di hqi) hKc
    (by rw [hK]; exact (one_smul F _).symm)

end BlockSemidirect

end QOU.BraidsAndKnots.HeckeQuantumInvolution
