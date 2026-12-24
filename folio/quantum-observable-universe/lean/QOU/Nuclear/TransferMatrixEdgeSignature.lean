import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic

/-!
# What a per-generator transfer operator can see of an edge change

Ref: [leitner2026] appendix "Mass and binding algorithms", blocks `tm-general-form`,
`tm-knot-pairs`, `tm-interactions`; mass-theory block `transfer-matrix-identities`.

Every crossing transfer operator of the appendix has the form
`T(c, d) = (c·h + d, c; c, d)` on `Fin 2 → R`, `h = q − q⁻¹`, with `(c, d) = (1, 0)` for `T_pp`,
`(1, −h/2)` for `T_mix` and `(1, −h)` for `T_nn`. Proved over any commutative ring with `q : Rˣ`:

* `T_eq_smul` — `T(c, d) = c • T_pp + d • 1`;
* `T_comm` — all transfer operators commute;
* `T_mulVec_plus`, `T_mulVec_minus` — common eigenvectors `(q, 1)` and `(1, −q)` with
  eigenvalues `c·q + d` and `d − c·q⁻¹`;
* `T_nn_mul_T_pp` — `T_nn = T_pp⁻¹`;
* `typeChange_eq_smul_one` — a change of crossing type at fixed `c` is `(d' − d) • 1`.
-/

namespace QOU.Nuclear.TransferMatrixEdgeSignature

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- The general crossing transfer operator `T(c, d)` on `Fin 2 → R`. -/
def T (q : Rˣ) (c d : R) : Module.End R (Fin 2 → R) where
  toFun v
    | 0 => (c * hq q + d) * v 0 + c * v 1
    | 1 => c * v 0 + d * v 1
  map_add' u v := by ext i; fin_cases i <;> (simp; try ring)
  map_smul' r v := by ext i; fin_cases i <;> (simp; try ring)

/-- `T_pp = T(1, 0)`. -/
def Tpp (q : Rˣ) : Module.End R (Fin 2 → R) := T q 1 0

/-- `T_nn = T(1, −h)`. -/
def Tnn (q : Rˣ) : Module.End R (Fin 2 → R) := T q 1 (-hq q)

/-- Plus eigenvector `(q, 1)`. -/
def vPlus (q : Rˣ) : Fin 2 → R
  | 0 => (q : R)
  | 1 => 1

/-- Minus eigenvector `(1, −q)`. -/
def vMinus (q : Rˣ) : Fin 2 → R
  | 0 => 1
  | 1 => -(q : R)

theorem T_eq_smul (q : Rˣ) (c d : R) :
    T q c d = c • Tpp q + d • (1 : Module.End R (Fin 2 → R)) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> (simp [T, Tpp]; try ring)

theorem T_comm (q : Rˣ) (c d c' d' : R) :
    T q c d * T q c' d' = T q c' d' * T q c d := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> simp [T, Module.End.mul_apply] <;> ring

theorem T_mulVec_plus (q : Rˣ) (c d : R) :
    T q c d (vPlus q) = (c * (q : R) + d) • vPlus q := by
  have hq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  ext i
  fin_cases i
  · simp [T, hq, vPlus]; linear_combination (-c) * hq1
  · simp [T, hq, vPlus]

theorem T_mulVec_minus (q : Rˣ) (c d : R) :
    T q c d (vMinus q) = (d - c * ((q⁻¹ : Rˣ) : R)) • vMinus q := by
  have hq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  ext i
  fin_cases i
  · simp [T, hq, vMinus]; ring
  · simp [T, hq, vMinus]; linear_combination (-c) * hq1

theorem T_nn_mul_T_pp (q : Rˣ) : Tnn q * Tpp q = (1 : Module.End R (Fin 2 → R)) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> (simp [Tnn, Tpp, T, hq, Module.End.mul_apply]; try ring)

theorem typeChange_eq_smul_one (q : Rˣ) (c d d' : R) :
    T q c d' - T q c d = (d' - d) • (1 : Module.End R (Fin 2 → R)) := by
  apply LinearMap.ext; intro v; ext i
  fin_cases i <;> (simp [T]; try ring)

end QOU.Nuclear.TransferMatrixEdgeSignature
