/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.KeystonePerronFrobeniusGroundState
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Genuine multi-block fusion instances of `PerronFrobeniusGroundState`

[`KeystonePerronFrobeniusGroundState.lean`](KeystonePerronFrobeniusGroundState.lean)
encodes Perron–Frobenius / Ocneanu–Wenzl up-to-scale uniqueness as a §3b-cond
`Prop`-class and ships a `Unit`-block (`1 × 1`) model. This file inhabits the
class over any ordered field `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `ℝ` completion or `Real.sqrt` imports, §7c) with two multi-block McKay /
fusion graphs:

1. **Truncated `SU(2)₂` (Ising / `A₃` path graph)** at any positive root `s2 : R`
   satisfying `s2 ^ 2 = 2` (`0 < s2`):
   `N = !![0, 1, 0; 1, 0, 1; 0, 1, 0]`, `ρ = s2`, `d = (1, s2, 1)`.
2. **Affine `D₄^{(1)}` (`K_{1,4}` star McKay graph)** unconditionally over every
   ordered field `R` (including `ℚ`):
   `N = !![0, 1, 1, 1, 1; 1, 0, 0, 0, 0; 1, 0, 0, 0, 0; 1, 0, 0, 0, 0; 1, 0, 0, 0, 0]`,
   `ρ = 2`, `d = (2, 1, 1, 1, 1)`.

In both models `pf_proportional` is proved unconditionally from finite linear
algebra: the Frobenius eigenspace is one-dimensional and spanned by `d`.
-/

open Matrix

namespace QOU.BraidKnot.Keystone

section Ising

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The `SU(2)₂` fundamental fusion operator: the path-graph `A₃` adjacency over `R`. -/
def isingN : Matrix (Fin 3) (Fin 3) R :=
  !![0, 1, 0; 1, 0, 1; 0, 1, 0]

/-- The Ising quantum-dimension vector `(1, s2, 1)` for a quadratic root `s2^2 = 2`. -/
def isingD (s2 : R) : Fin 3 → R := ![1, s2, 1]

/-- The Frobenius eigenvalue `ρ = s2` (`[2]_q` at the Ising level). -/
def isingRho (s2 : R) : R := s2

/-- The `SU(2)₂` (Ising) instance of `PerronFrobeniusGroundState` over any ordered
commutative ring carrying a positive square root `s2` of `2`. -/
theorem instIsingPFGroundState (s2 : R) (hs2_pos : 0 < s2) (hs2_sq : s2 ^ 2 = 2) :
    PerronFrobeniusGroundState (isingN (R := R)) (isingRho s2) (isingD s2) where
  N_nonneg i j := by
    fin_cases i <;> fin_cases j <;> simp [isingN]
  d_pos i := by
    fin_cases i <;> simp [isingD, hs2_pos]
  d_eigen := by
    funext i
    fin_cases i <;>
      simp [isingN, isingD, isingRho, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Pi.smul_apply, smul_eq_mul]
    linear_combination -hs2_sq
  pf_proportional := by
    intro v _ heig
    have h0 : v 1 = s2 * v 0 := by
      have := congrFun heig 0
      simpa [isingN, isingRho, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have h2 : v 1 = s2 * v 2 := by
      have := congrFun heig 2
      simpa [isingN, isingRho, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hv02 : v 0 = v 2 :=
      mul_left_cancel₀ hs2_pos.ne' (h0.symm.trans h2)
    refine ⟨v 0, funext (fun i => ?_)⟩
    fin_cases i <;> simp [isingD, Pi.smul_apply, smul_eq_mul]
    · rw [h0]; ring
    · exact hv02.symm

end Ising

section AffineD4

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The affine `D₄^{(1)}` (`K_{1,4}` star) McKay adjacency matrix on `5` vertices. -/
def affineD4N : Matrix (Fin 5) (Fin 5) R :=
  !![0, 1, 1, 1, 1;
     1, 0, 0, 0, 0;
     1, 0, 0, 0, 0;
     1, 0, 0, 0, 0;
     1, 0, 0, 0, 0]

/-- The affine `D₄^{(1)}` Kac-mark / Frobenius eigenvector `(2, 1, 1, 1, 1)`. -/
def affineD4D : Fin 5 → R := ![2, 1, 1, 1, 1]

/-- Unconditional multi-block `PerronFrobeniusGroundState` instance over every ordered
commutative ring `R` (including `ℤ`), realized on the `5`-block affine `D₄^{(1)}` star graph with
rational Frobenius eigenvalue `2` and non-constant positive weights `(2, 1, 1, 1, 1)`. -/
instance instAffineD4PFGroundState :
    PerronFrobeniusGroundState (affineD4N (R := R)) (2 : R) (affineD4D (R := R)) where
  N_nonneg i j := by
    fin_cases i <;> fin_cases j <;> simp [affineD4N]
  d_pos i := by
    fin_cases i <;> simp [affineD4D]
  d_eigen := by
    funext i
    fin_cases i <;>
      simp [affineD4N, affineD4D, Matrix.mulVec, dotProduct,
        Fin.sum_univ_five, Pi.smul_apply, smul_eq_mul]
    norm_num
  pf_proportional := by
    intro v _ heig
    have h1 : v 0 = 2 * v 1 := by
      have := congrFun heig 1
      simpa [affineD4N, Matrix.mulVec, dotProduct, Fin.sum_univ_five] using this
    have h2 : v 0 = 2 * v 2 := by
      have := congrFun heig 2
      simpa [affineD4N, Matrix.mulVec, dotProduct, Fin.sum_univ_five] using this
    have h3 : v 0 = 2 * v 3 := by
      have := congrFun heig 3
      simpa [affineD4N, Matrix.mulVec, dotProduct, Fin.sum_univ_five] using this
    have h4 : v 0 = 2 * v 4 := by
      have := congrFun heig 4
      simpa [affineD4N, Matrix.mulVec, dotProduct, Fin.sum_univ_five] using this
    have htwo : (2 : R) ≠ 0 := two_ne_zero
    refine ⟨v 1, funext (fun i => ?_)⟩
    fin_cases i <;> simp [affineD4D, Pi.smul_apply, smul_eq_mul]
    · rw [h1]; ring
    · exact (mul_left_cancel₀ htwo (h2.symm.trans h1))
    · exact (mul_left_cancel₀ htwo (h3.symm.trans h1))
    · exact (mul_left_cancel₀ htwo (h4.symm.trans h1))

end AffineD4

end QOU.BraidKnot.Keystone
