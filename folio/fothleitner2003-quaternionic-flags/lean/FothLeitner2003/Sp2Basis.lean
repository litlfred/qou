import Mathlib.Algebra.Quaternion
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic

/-!
# §4 The basis of `𝔰𝔭(2)` and its commutator table — [fothleitner2003, §4]

The paper's basis of `𝔰𝔭(2)`, for `x ∈ {i, j, k}`:
```
E = [[0, 1], [-1, 0]]   S_x = [[0, x], [x, 0]]
H_x = [[x, 0], [0, -x]] M_x = [[x, 0], [0, x]]
```
Everything is stated over `ℍ[R]` for an arbitrary commutative ring `R` (the paper uses
`R = ℝ`). The commutator is `⁅A, B⁆ = A B - B A`.

## Two signs in the printed table differ from the computation

With `⁅A, B⁆ = A B − B A` the matrices satisfy
* `⁅S_x, E⁆ = −2 H_x` (printed: `2 H_x`), see `comm_S_E`, `paper_comm_S_E_false`;
* `⁅S_x, H_x⁆ = 2 E` (printed: `−2 E`), see `comm_S_H_self`, `paper_comm_S_H_false`.

No single bracket convention repairs both: `⁅A, B⁆ = B A − A B` would also flip
`⁅H_x, E⁆ = 2 S_x`, which holds as printed (`comm_H_E`). The invariance of
`Λ = E ∧ S_i ∧ S_j ∧ S_k` under the spheroid (Proposition 4.1) does not depend on these
two signs: it uses only brackets with `M_x` and `H_x`, and the one corrected bracket
among them, `⁅H_x, S_x⁆`, is a multiple of `E`, so its term in `ad_{H_x} Λ` repeats `E`
and vanishes. That check is by hand; `ad_X Λ = 0` is not yet formalised.
-/

namespace FothLeitner2003.Sp2

open Matrix Quaternion

variable {R : Type*} [CommRing R]

/-- The quaternion units. -/
def qi : ℍ[R] := ⟨0, 1, 0, 0⟩
/-- The quaternion unit `j`. -/
def qj : ℍ[R] := ⟨0, 0, 1, 0⟩
/-- The quaternion unit `k`. -/
def qk : ℍ[R] := ⟨0, 0, 0, 1⟩

/-- `E = [[0, 1], [-1, 0]]`. -/
def E : Matrix (Fin 2) (Fin 2) ℍ[R] := !![0, 1; -1, 0]
/-- `S_x = [[0, x], [x, 0]]`. -/
def S (x : ℍ[R]) : Matrix (Fin 2) (Fin 2) ℍ[R] := !![0, x; x, 0]
/-- `H_x = [[x, 0], [0, -x]]`. -/
def H (x : ℍ[R]) : Matrix (Fin 2) (Fin 2) ℍ[R] := !![x, 0; 0, -x]
/-- `M_x = [[x, 0], [0, x]]`. -/
def M (x : ℍ[R]) : Matrix (Fin 2) (Fin 2) ℍ[R] := !![x, 0; 0, x]

/-- The commutator `A B − B A`. -/
def comm (A B : Matrix (Fin 2) (Fin 2) ℍ[R]) : Matrix (Fin 2) (Fin 2) ℍ[R] := A * B - B * A

/-- The tactic closing every entry of a `2 × 2` quaternion matrix identity. -/
macro "qmat" : tactic =>
  `(tactic| (refine Matrix.ext fun a b => ?_; fin_cases a <;> fin_cases b <;>
    (ext <;> simp [comm, E, S, H, M, qi, qj, qk, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.sub_apply, Matrix.smul_apply, Matrix.add_apply, Matrix.star_apply] <;> ring_nf)))

/-! ### Membership in `𝔰𝔭(2)`: `X + X* = 0` -/

lemma E_mem : E + star (E : Matrix (Fin 2) (Fin 2) ℍ[R]) = 0 := by qmat

lemma S_mem_qi : S qi + star (S (qi : ℍ[R])) = 0 := by qmat
lemma H_mem_qi : H qi + star (H (qi : ℍ[R])) = 0 := by qmat
lemma M_mem_qi : M qi + star (M (qi : ℍ[R])) = 0 := by qmat

/-! ### Quaternion units -/

lemma qi_mul_qi : (qi : ℍ[R]) * qi = -1 := by ext <;> simp [qi]
lemma qi_mul_qj : (qi : ℍ[R]) * qj = qk := by ext <;> simp [qi, qj, qk]
lemma qj_mul_qk : (qj : ℍ[R]) * qk = qi := by ext <;> simp [qi, qj, qk]
lemma qk_mul_qi : (qk : ℍ[R]) * qi = qj := by ext <;> simp [qi, qj, qk]

/-! ### The commutator table

Entries true for every quaternion `x`, then the entries for the units. -/

lemma comm_M_E (x : ℍ[R]) : comm (M x) E = 0 := by qmat

lemma comm_H_E (x : ℍ[R]) : comm (H x) E = (2 : R) • S x := by qmat

/-- Corrected entry: `⁅S_x, E⁆ = −2 H_x` (printed: `2 H_x`). -/
lemma comm_S_E (x : ℍ[R]) : comm (S x) E = (-2 : R) • H x := by qmat

lemma comm_S_M_self (x : ℍ[R]) : comm (S x) (M x) = 0 := by qmat
lemma comm_H_M_self (x : ℍ[R]) : comm (H x) (M x) = 0 := by qmat
lemma comm_M_M_self (x : ℍ[R]) : comm (M x) (M x) = 0 := by qmat
lemma comm_H_H_self (x : ℍ[R]) : comm (H x) (H x) = 0 := by qmat
lemma comm_S_S_self (x : ℍ[R]) : comm (S x) (S x) = 0 := by qmat

/-- Corrected entry: `⁅S_x, H_x⁆ = 2 E` (printed: `−2 E`), for `x = i`. -/
lemma comm_S_H_qi : comm (S (qi : ℍ[R])) (H qi) = (2 : R) • E := by qmat
lemma comm_S_H_qj : comm (S (qj : ℍ[R])) (H qj) = (2 : R) • E := by qmat
lemma comm_S_H_qk : comm (S (qk : ℍ[R])) (H qk) = (2 : R) • E := by qmat

/-- `⁅S_x, H_y⁆ = 0` for distinct units. -/
lemma comm_S_H_qi_qj : comm (S qi) (H (qj : ℍ[R])) = 0 := by qmat
lemma comm_S_H_qj_qi : comm (S qj) (H (qi : ℍ[R])) = 0 := by qmat
lemma comm_S_H_qi_qk : comm (S qi) (H (qk : ℍ[R])) = 0 := by qmat
lemma comm_S_H_qk_qi : comm (S qk) (H (qi : ℍ[R])) = 0 := by qmat
lemma comm_S_H_qj_qk : comm (S qj) (H (qk : ℍ[R])) = 0 := by qmat
lemma comm_S_H_qk_qj : comm (S qk) (H (qj : ℍ[R])) = 0 := by qmat

/-- `⁅S_x, M_y⁆ = 2 S_{xy}` for distinct units (cyclic case `i, j`). -/
lemma comm_S_M_qi_qj : comm (S qi) (M (qj : ℍ[R])) = (2 : R) • S qk := by qmat
lemma comm_S_M_qj_qk : comm (S qj) (M (qk : ℍ[R])) = (2 : R) • S qi := by qmat
lemma comm_S_M_qk_qi : comm (S qk) (M (qi : ℍ[R])) = (2 : R) • S qj := by qmat
lemma comm_S_M_qj_qi : comm (S qj) (M (qi : ℍ[R])) = (-2 : R) • S qk := by qmat
lemma comm_S_M_qk_qj : comm (S qk) (M (qj : ℍ[R])) = (-2 : R) • S qi := by qmat
lemma comm_S_M_qi_qk : comm (S qi) (M (qk : ℍ[R])) = (-2 : R) • S qj := by qmat

/-- `⁅H_x, M_y⁆ = 2 H_{xy}` for distinct units (cyclic case). -/
lemma comm_H_M_qi_qj : comm (H qi) (M (qj : ℍ[R])) = (2 : R) • H qk := by qmat
lemma comm_H_M_qj_qk : comm (H qj) (M (qk : ℍ[R])) = (2 : R) • H qi := by qmat
lemma comm_H_M_qk_qi : comm (H qk) (M (qi : ℍ[R])) = (2 : R) • H qj := by qmat

/-- `⁅M_x, M_y⁆ = ⁅H_x, H_y⁆ = ⁅S_x, S_y⁆ = 2 M_{xy}` for distinct units (cyclic case). -/
lemma comm_MM_HH_SS_qi_qj :
    comm (M qi) (M (qj : ℍ[R])) = (2 : R) • M qk ∧
    comm (H qi) (H (qj : ℍ[R])) = (2 : R) • M qk ∧
    comm (S qi) (S (qj : ℍ[R])) = (2 : R) • M qk := ⟨by qmat, by qmat, by qmat⟩

/-! ### The two printed entries are false whenever `4 ≠ 0` -/

/-- The printed `⁅S_x, E⁆ = 2 H_x` fails for `x = i` as soon as `4 ≠ 0` in `R`. -/
theorem paper_comm_S_E_false (h4 : (4 : R) ≠ 0) :
    comm (S (qi : ℍ[R])) E ≠ (2 : R) • H qi := by
  intro h
  rw [comm_S_E] at h
  have h00 := congrArg (fun A => (A 0 0).imI) h
  simp [H, qi] at h00
  apply h4; linear_combination -h00

/-- The printed `⁅S_x, H_x⁆ = −2 E` fails for `x = i` as soon as `4 ≠ 0` in `R`. -/
theorem paper_comm_S_H_false (h4 : (4 : R) ≠ 0) :
    comm (S (qi : ℍ[R])) (H qi) ≠ (-2 : R) • E := by
  intro h
  rw [comm_S_H_qi] at h
  have h01 := congrArg (fun A => (A 0 1).re) h
  simp [E] at h01
  apply h4; linear_combination h01

/-! ### Erratum E4.1: the two printed entries and their corrections

Each printed entry is stated as printed, with `sorry`, for the units `x ∈ {i, j, k}` over `ℝ`,
the paper's setting; its correction is proved over any commutative ring. Process:
`paper-erratum-formalisation` (folio-assistant-sci). -/

/-- **The entry `⁅S_x, E⁆ = 2 H_x` of [fothleitner2003, §4], as printed.**

Erratum: E4.1 (as printed). False: `paper_comm_S_E_false`; corrected: `comm_S_E_unit`. -/
theorem comm_S_E_as_printed (x : ℍ[ℝ]) (_hx : x = qi ∨ x = qj ∨ x = qk) :
    comm (S x) E = (2 : ℝ) • H x := by
  -- Ref: [fothleitner2003] §4, table of commutators
  -- Erratum: E4.1 (as printed). The sign is wrong; see `paper_comm_S_E_false`.
  sorry

/-- **The entry `⁅S_x, E⁆`, corrected:** `⁅S_x, E⁆ = −2 H_x` for the units.

Erratum: E4.1 (corrected). Refutes `comm_S_E_as_printed` through `paper_comm_S_E_false`. -/
theorem comm_S_E_unit (x : ℍ[R]) (_hx : x = qi ∨ x = qj ∨ x = qk) :
    comm (S x) E = (-2 : R) • H x := comm_S_E x

/-- **The entry `⁅S_x, H_x⁆ = −2 E` of [fothleitner2003, §4], as printed.**

Erratum: E4.1 (as printed). False: `paper_comm_S_H_false`; corrected: `comm_S_H_unit`. -/
theorem comm_S_H_as_printed (x : ℍ[ℝ]) (_hx : x = qi ∨ x = qj ∨ x = qk) :
    comm (S x) (H x) = (-2 : ℝ) • E := by
  -- Ref: [fothleitner2003] §4, table of commutators
  -- Erratum: E4.1 (as printed). The sign is wrong; see `paper_comm_S_H_false`.
  sorry

/-- **The entry `⁅S_x, H_x⁆`, corrected:** `⁅S_x, H_x⁆ = 2 E` for the units.

Erratum: E4.1 (corrected). Refutes `comm_S_H_as_printed` through `paper_comm_S_H_false`. -/
theorem comm_S_H_unit (x : ℍ[R]) (hx : x = qi ∨ x = qj ∨ x = qk) :
    comm (S x) (H x) = (2 : R) • E := by
  rcases hx with rfl | rfl | rfl
  · exact comm_S_H_qi
  · exact comm_S_H_qj
  · exact comm_S_H_qk

end FothLeitner2003.Sp2
