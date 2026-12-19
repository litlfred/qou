import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.QuantumObservableUniverses.NSymSlotDerivation

What the Hoefsmit slot realisation (`thm:hoefsmit-ew-cell-content`) forces for
`𝒩_sym = tr_F(e_sym^EW · e_H)` of `conj:g-action-on-aether`.
Audit: `docs/audits/2026-11-20-nsym-derivation.md`.
Compute twin: `computations/nsym_slot_trace_derivation.py`.

Each carrier acts on one strand pair `V ⊗ V`, `V` two-dimensional, through the
Hecke generator `S` (the `Ř`-matrix, eigenvalues `q` and `-q⁻¹`).  The pivotal
trace is `qtr x = trace (diag(q², 1, 1, q⁻²) * x)`.  Over a generic commutative ring `R`
(§7c; `q⁻¹` is `Ring.inverse q`), with `q` and `[2]_q = q + q⁻¹` units (over a field: nonzero):

* `S_hecke`: `S² = (q - q⁻¹) S + 1`.
* `S_pow_mul_ep`, `S_pow_mul_em`: the sym/alt idempotents `e±` are the
  `q^n` / `(-q⁻¹)^n` eigenprojectors of every carrier `Sⁿ` (in particular of
  `σ⁴, σ⁶, σ⁸`), so the image does not depend on the carrier power.
* `qtr_one = [2]²`, `qtr_ep = [3]`, `qtr_em = 1`, `qtr_S = q³ + q`
  (`= z_D [2]²` with `z_D = q³/(q²+1)`, convention D).
* `em_eq_cup_cap`, `cap_cup`: `e⁻ = d · u wᵀ` with `w · u = [2]`: `e⁻` is the
  rank-one idempotent that factors through the unit, the shape (G-4) demands.
* `alt_eigvec_unique`: every `-q⁻¹`-eigenvector of `S` is a multiple of `u`,
  so on a `V ⊗ V` host the (G-3)/(G-4) idempotent is `e⁻` and nothing else.
* `qtr6_kron`: the pivotal trace on `V^{⊗6}` is multiplicative on Kronecker
  products of slot operators.
* `composite_eq_tensor`: on `V^{⊗6}` the composite `(e⁺⊗e⁺⊗1)(1⊗1⊗e⁻)` equals
  the tensor `e⁺⊗e⁺⊗e⁻`, so the composite/tensor alternative of
  `NSymTraceAlgebra` does not arise.
* `nsym_slot`: `qtr6 (e⁺ ⊗ e⁺ ⊗ e⁻) = [3]²`.

The physical identifications (carrier ↔ slot, `e_sym^EW` = sym channel of
the `W` and `Z` slots, `H` slot = `V ⊗ V`) are inputs, not proved here.
The anchor `213.11` is not used.
-/

namespace QOU.QuantumObservableUniverses.NSymSlotDerivation

open Matrix

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹` (`Ring.inverse`; the field inverse over a field). -/
noncomputable def two (q : R) : R := q + Ring.inverse q

/-- Hecke generator (`Ř`-matrix) on `V ⊗ V`, basis `00, 01, 10, 11`. -/
noncomputable def S (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, q - Ring.inverse q, 1, 0; 0, 1, 0, 0; 0, 0, 0, q]

/-- Symmetric (eigenvalue `q`) idempotent `e⁺ = (S + q⁻¹)/[2]`. -/
noncomputable def ep (q : R) : Matrix (Fin 4) (Fin 4) R :=
  Ring.inverse (two q) • (S q + Ring.inverse q • 1)

/-- Antisymmetric (eigenvalue `-q⁻¹`) idempotent `e⁻ = (q - S)/[2]`. -/
noncomputable def em (q : R) : Matrix (Fin 4) (Fin 4) R := Ring.inverse (two q) • (q • 1 - S q)

/-- Pivotal element `K ⊗ K`, `K = diag(q, q⁻¹)`. -/
noncomputable def KK (q : R) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.diagonal ![q * q, 1, 1, Ring.inverse q * Ring.inverse q]

/-- Pivotal (quantum) trace on `V ⊗ V`. -/
noncomputable def qtr (q : R) (x : Matrix (Fin 4) (Fin 4) R) : R := trace (KK q * x)

/-- Cup `u : 𝟙 → V ⊗ V` (the `q`-singlet). -/
def u (q : R) : Fin 4 → R := ![0, 1, -q, 0]

/-- Cap `w : V ⊗ V → 𝟙`. -/
noncomputable def w (q : R) : Fin 4 → R := ![0, Ring.inverse q, -1, 0]

/-- `[2]_q` a unit gives `1 + q²` a unit (over a field: `[2]_q ≠ 0` gives `1 + q² ≠ 0`). -/
theorem one_add_sq_isUnit (q : R) (hq : IsUnit q) (h2 : IsUnit (two q)) :
    IsUnit ((1 : R) + q ^ 2) := by
  have e := Ring.mul_inverse_cancel _ hq
  have hfac : (1 : R) + q ^ 2 = q * two q := by unfold two; linear_combination -e
  rw [hfac]
  exact hq.mul h2

/-- `[2]_q⁻¹ = q/(1 + q²)`. -/
theorem two_inv (q : R) (hq : IsUnit q) (h2 : IsUnit (two q)) :
    Ring.inverse (two q) = q * Ring.inverse (1 + q ^ 2) := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  have ea := Ring.mul_inverse_cancel _ (one_add_sq_isUnit q hq h2)
  unfold two at e2 ⊢
  generalize Ring.inverse (q + Ring.inverse q) = T at *
  generalize Ring.inverse (1 + q ^ 2) = A at *
  linear_combination -T * A * e - T * ea + q * A * e2

section
variable (q : R) (hq : IsUnit q)
include hq

theorem S_hecke : S q * S q = (q - Ring.inverse q) • S q + 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · linear_combination (1) * e
  · linear_combination (1) * e

variable (h2 : IsUnit (two q))
include h2

theorem S_mul_ep : S q * ep q = q • ep q := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold two at e2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [ep, two, S, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · linear_combination (-Ring.inverse (q + Ring.inverse q)) * e
  · ring
  · ring
  · linear_combination (-Ring.inverse (q + Ring.inverse q)) * e

theorem S_mul_em : S q * em q = (-Ring.inverse q) • em q := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold two at e2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [em, two, S, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · linear_combination (Ring.inverse (q + Ring.inverse q)) * e
  · ring
  · ring
  · linear_combination (-Ring.inverse (q + Ring.inverse q)) * e

/-- Every carrier `Sⁿ` (e.g. `σ⁴, σ⁶, σ⁸`) has `e⁺` as its `qⁿ`-eigenprojector. -/
theorem S_pow_mul_ep (n : ℕ) : S q ^ n * ep q = q ^ n • ep q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Matrix.mul_assoc, ih, Matrix.mul_smul, S_mul_ep q hq h2,
      smul_smul, pow_succ]

/-- … and `e⁻` as its `(-q⁻¹)ⁿ`-eigenprojector. -/
theorem S_pow_mul_em (n : ℕ) : S q ^ n * em q = (-Ring.inverse q) ^ n • em q := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Matrix.mul_assoc, ih, Matrix.mul_smul, S_mul_em q hq h2,
      smul_smul, pow_succ]

theorem ep_add_em : ep q + em q = 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold two at e2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [ep, em, two, S, Matrix.one_apply]
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * e2
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * e2
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * e2
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * e2

/-- `qtr e⁺ = q² + 1 + q⁻² = [3]_q`. -/
theorem qtr_ep : qtr q (ep q) = q ^ 2 + 1 + Ring.inverse q ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold two at e2
  simp [qtr, KK, ep, two, S, Matrix.trace, Fin.sum_univ_four, Matrix.diagonal_mul,
    Matrix.one_apply]
  · linear_combination (-(q^2 + Ring.inverse q^2 + 1)*(q*Ring.inverse (q + Ring.inverse q)
      + Ring.inverse q*Ring.inverse (q + Ring.inverse q) - 1)*(q^2*Ring.inverse q^2
      + q*Ring.inverse q + 1)) * e + (q^3*Ring.inverse q^3*(q^2 + Ring.inverse q^2 + 1)) * e2

/-- `qtr e⁻ = 1`. -/
theorem qtr_em : qtr q (em q) = 1 := by
  have e := Ring.mul_inverse_cancel _ hq
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold two at e2
  simp [qtr, KK, em, two, S, Matrix.trace, Fin.sum_univ_four, Matrix.diagonal_mul,
    Matrix.one_apply]
  · linear_combination (-q*Ring.inverse (q + Ring.inverse q) - Ring.inverse q*Ring.inverse (q
      + Ring.inverse q) + 1) * e + (q*Ring.inverse q) * e2

/-- `e⁻ = [2]⁻¹ · u wᵀ`: the alt idempotent factors through the unit. -/
theorem em_eq_cup_cap : em q = Ring.inverse (two q) • Matrix.vecMulVec (u q) (w q) := by
  have e := Ring.mul_inverse_cancel _ hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [em, S, u, w, Matrix.vecMulVec, Matrix.one_apply]
  · linear_combination (-Ring.inverse (two q)) * e

end

section
variable (q : R) (hq : IsUnit q)
include hq

theorem qtr_one : qtr q 1 = (q + Ring.inverse q) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hq
  simp [qtr, KK, Matrix.trace, Fin.sum_univ_four]
  · linear_combination (-2) * e

/-- `qtr S = q³ + q`; with `z_D = q³/(q²+1)` this is `z_D [2]²` (convention D). -/
theorem qtr_S : qtr q (S q) = q ^ 3 + q := by
  have e := Ring.mul_inverse_cancel _ hq
  simp [qtr, KK, S, Matrix.trace, Fin.sum_univ_four, Matrix.diagonal_mul]
  · linear_combination (Ring.inverse q) * e

/-- Convention D: `qtr S / qtr 1 = q³/(q²+1)`. -/
theorem qtr_S_div_qtr_one (hq2 : IsUnit (q ^ 2 + 1)) :
    qtr q (S q) * Ring.inverse (qtr q 1) = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel _ hq
  have ea := Ring.mul_inverse_cancel _ hq2
  have hs : IsUnit (q + Ring.inverse q) := by
    have hfac : q + Ring.inverse q = (q ^ 2 + 1) * Ring.inverse q := by
      linear_combination -q * e
    rw [hfac]
    exact hq2.mul (isUnit_ring_inverse.mpr hq)
  have es := Ring.mul_inverse_cancel _ hs
  rw [qtr_S q hq, qtr_one q hq, ← Ring.inverse_pow]
  generalize Ring.inverse (q + Ring.inverse q) = T at *
  generalize Ring.inverse (q ^ 2 + 1) = A at *
  have hT : T = q * A := by
    linear_combination -T * A * e - T * ea + q * A * es
  rw [hT]
  linear_combination q ^ 3 * A * ea

/-- `w · u = [2]_q`: the loop value. -/
theorem cap_cup : w q ⬝ᵥ u q = q + Ring.inverse q := by
  simp [w, u, dotProduct, Fin.sum_univ_four]
  ring

/-- Uniqueness of the singlet: every `-q⁻¹`-eigenvector of `S` is `v 1 • u`
    (given `[2]_q` a unit; over a field: `[2]_q ≠ 0`). -/
theorem alt_eigvec_unique (h2 : IsUnit (q + Ring.inverse q)) (v : Fin 4 → R)
    (hv : S q *ᵥ v = (-Ring.inverse q) • v) : v = v 1 • u q := by
  have e := Ring.mul_inverse_cancel _ hq
  have e0 := congrFun hv 0
  have e2 := congrFun hv 2
  have e3 := congrFun hv 3
  simp [S, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at e0 e2 e3
  have h0 : v 0 = 0 := by
    have : (q + Ring.inverse q) * v 0 = 0 := by linear_combination e0
    exact (h2.mul_right_eq_zero).mp this
  have h3 : v 3 = 0 := by
    have : (q + Ring.inverse q) * v 3 = 0 := by linear_combination e3
    exact (h2.mul_right_eq_zero).mp this
  have h2' : v 2 = -q * v 1 := by
    · linear_combination (-(v 2)) * e + (q) * e2
  ext i
  fin_cases i <;> simp [u, h0, h3, h2'] <;> ring

end

/-- Pivotal element on `V^{⊗6}` (three slots). -/
noncomputable def K6 (q : R) := kroneckerMap (· * ·) (KK q) (kroneckerMap (· * ·) (KK q) (KK q))

/-- Pivotal trace on `V^{⊗6}`. -/
noncomputable def qtr6 (q : R) (x : Matrix (Fin 4 × Fin 4 × Fin 4) (Fin 4 × Fin 4 × Fin 4) R) : R :=
  trace (K6 q * x)

/-- Slot multiplicativity of the pivotal trace. -/
theorem qtr6_kron (q : R) (a b c : Matrix (Fin 4) (Fin 4) R) :
    qtr6 q (kroneckerMap (· * ·) a (kroneckerMap (· * ·) b c)) =
      qtr q a * qtr q b * qtr q c := by
  unfold qtr6 K6 qtr
  rw [← Matrix.mul_kronecker_mul, ← Matrix.mul_kronecker_mul, Matrix.trace_kronecker,
    Matrix.trace_kronecker, mul_assoc]

/-- On `V^{⊗6}`, the composite of the EW-sym idempotent with the Higgs-slot
    idempotent is their tensor product. -/
theorem composite_eq_tensor (a b c : Matrix (Fin 4) (Fin 4) R) :
    kroneckerMap (· * ·) a (kroneckerMap (· * ·) b 1) *
      kroneckerMap (· * ·) 1 (kroneckerMap (· * ·) 1 c) =
      kroneckerMap (· * ·) a (kroneckerMap (· * ·) b c) := by
  rw [← Matrix.mul_kronecker_mul, ← Matrix.mul_kronecker_mul]
  simp

/-- **Slot value of `𝒩_sym`.** `qtr6 (e⁺ ⊗ e⁺ ⊗ e⁻) = [3]_q²`. -/
theorem nsym_slot (q : R) (hq : IsUnit q) (h2 : IsUnit (two q)) :
    qtr6 q (kroneckerMap (· * ·) (ep q) (kroneckerMap (· * ·) (ep q) (em q))) =
      (q ^ 2 + 1 + Ring.inverse q ^ 2) ^ 2 := by
  rw [qtr6_kron, qtr_ep q hq h2, qtr_em q hq h2]; ring

/-- The all-sym joint idempotent `E(+,+,+)` has trace `[3]_q³`. -/
theorem qtr6_all_sym (q : R) (hq : IsUnit q) (h2 : IsUnit (two q)) :
    qtr6 q (kroneckerMap (· * ·) (ep q) (kroneckerMap (· * ·) (ep q) (ep q))) =
      (q ^ 2 + 1 + Ring.inverse q ^ 2) ^ 3 := by
  rw [qtr6_kron, qtr_ep q hq h2]; ring

end QOU.QuantumObservableUniverses.NSymSlotDerivation
