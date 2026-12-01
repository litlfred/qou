/-
F18b: braid relation ↔ dilog identity, the finite (spin-½) part. Pre-registered in
`f18b_preregistration.md`. Basis of V ⊗ V: 0 = v₊v₊, 1 = v₊v₋, 2 = v₋v₊, 3 = v₋v₋.

* `S`               the corpus Hecke generator: q on v₊v₊ and v₋v₋, the block [[0,1],[1,h]] on (v₊v₋, v₋v₊).
* `S_eq_quasiR`     S = s · P ∘ q^{H⊗H/2} ∘ (1 + h E⊗F), with s² = q. The quasi-R factor 1 + h E⊗F is the
                    q-exponential truncated at order 1 (F⊗E is square-zero on V ⊗ V).
* `S_hecke`         σ² = hσ + 1, given h q = q² − 1 (i.e. h = q − q⁻¹).
* `braid_rel`       S₁₂S₂₃S₁₂ = S₂₃S₁₂S₂₃ on V^{⊗3}, given h q = q² − 1.
* `braid_rel_needs` conversely the braid relation's (v₊v₊v₋) entry forces h(hq − q² + 1) = 0.
So, with the diagonal fixed at q, the braid relation and the Hecke relation impose the SAME condition
on the order-1 dilog coefficient: h = q − q⁻¹ (or h = 0).
-/
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

namespace F18b

open Matrix

variable {R : Type*} [CommRing R]

/-- The corpus generator on V ⊗ V. -/
def S (q h : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, h, 0;
     0, 0, 0, q]

/-- The universal R-matrix ingredients on V ⊗ V, with s a square root of q (s² = q, s t = 1). -/
def qHH (s t : R) : Matrix (Fin 4) (Fin 4) R := Matrix.diagonal ![s, t, t, s]
/-- 1 + h E⊗F : E⊗F sends v₋v₊ ↦ v₊v₋ (column 2 → row 1). -/
def oneEF (h : R) : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 1, h, 0;
     0, 0, 1, 0;
     0, 0, 0, 1]
/-- The flip P. -/
def P : Matrix (Fin 4) (Fin 4) R :=
  !![1, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, 0, 0;
     0, 0, 0, 1]

theorem S_eq_quasiR (q h s t : R) (hs : s * s = q) (hst : s * t = 1) :
    S q h = s • (P * qHH s t * oneEF h) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S, P, qHH, oneEF, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, Matrix.vecMul, dotProduct] <;>
    first
    | ring1
    | linear_combination hs
    | linear_combination (-1 : R) * hs
    | linear_combination hst
    | linear_combination h * hst
    | linear_combination (-1 : R) * hst
    | linear_combination (-h) * hst

theorem S_hecke (q h : R) (hq : h * q = q ^ 2 - 1) :
    S q h * S q h = h • S q h + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S, Matrix.mul_apply, Fin.sum_univ_four] <;>
    first
    | ring1
    | linear_combination hq
    | linear_combination (-1 : R) * hq

/-- Bits of an index of V^{⊗3}: i = 4a + 2b + c. -/
def b0 (i : Fin 8) : Fin 2 := ⟨i.val / 4, by omega⟩
def b1 (i : Fin 8) : Fin 2 := ⟨(i.val / 2) % 2, by omega⟩
def b2 (i : Fin 8) : Fin 2 := ⟨i.val % 2, by omega⟩
def pair (a b : Fin 2) : Fin 4 := ⟨2 * a.val + b.val, by omega⟩

/-- S acting on tensor factors 1,2 and on factors 2,3. -/
def S12 (q h : R) : Matrix (Fin 8) (Fin 8) R := fun i j =>
  if b2 i = b2 j then S q h (pair (b0 i) (b1 i)) (pair (b0 j) (b1 j)) else 0
def S23 (q h : R) : Matrix (Fin 8) (Fin 8) R := fun i j =>
  if b0 i = b0 j then S q h (pair (b1 i) (b2 i)) (pair (b1 j) (b2 j)) else 0

theorem S12_eq (q h : R) : S12 q h =
    !![q, 0, 0, 0, 0, 0, 0, 0;
       0, q, 0, 0, 0, 0, 0, 0;
       0, 0, 0, 0, 1, 0, 0, 0;
       0, 0, 0, 0, 0, 1, 0, 0;
       0, 0, 1, 0, h, 0, 0, 0;
       0, 0, 0, 1, 0, h, 0, 0;
       0, 0, 0, 0, 0, 0, q, 0;
       0, 0, 0, 0, 0, 0, 0, q] := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

theorem S23_eq (q h : R) : S23 q h =
    !![q, 0, 0, 0, 0, 0, 0, 0;
       0, 0, 1, 0, 0, 0, 0, 0;
       0, 1, h, 0, 0, 0, 0, 0;
       0, 0, 0, q, 0, 0, 0, 0;
       0, 0, 0, 0, q, 0, 0, 0;
       0, 0, 0, 0, 0, 0, 1, 0;
       0, 0, 0, 0, 0, 1, h, 0;
       0, 0, 0, 0, 0, 0, 0, q] := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

set_option maxHeartbeats 4000000 in
theorem braid_rel (q h : R) (hq : h * q = q ^ 2 - 1) :
    S12 q h * S23 q h * S12 q h = S23 q h * S12 q h * S23 q h := by
  rw [S12_eq, S23_eq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_eight] <;>
    first
    | ring1
    | linear_combination h * hq
    | linear_combination (-h) * hq

/-- The braid relation fails unless h (h q − q² + 1) = 0: its diagonal entry at v₋v₊v₊ (index 4). -/
theorem braid_rel_needs (q h : R)
    (hb : S12 q h * S23 q h * S12 q h = S23 q h * S12 q h * S23 q h) :
    h * (h * q - q ^ 2 + 1) = 0 := by
  have := congrFun (congrFun hb 4) 4
  simp [S12, S23, S, b0, b1, b2, pair, Matrix.mul_apply, Fin.sum_univ_eight] at this
  first
  | linear_combination this
  | linear_combination (-1 : R) * this

end F18b
