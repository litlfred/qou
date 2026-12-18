import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# A2 finish (1): explicit 8×8 charge symmetry Θ = Δ·F·ρ on V^{⊗3}

Jimbo braiding `Ř` on `V ⊗ V` (basis `uu,ud,du,dd`, `h = q − qi`), `σ0 = Ř ⊗ 1`, `σ1 = 1 ⊗ Ř`
on `V^{⊗3}` (basis index `4a+2b+c`, `0 = u`, `1 = d`), `K^{⊗3} = q^{#d − #u}`.
`G = F·ρ` (spin flip on every strand composed with tensor reversal), `Θ = σ0 σ1 σ0 G`.
Ring-first over any `CommRing` with `q * qi = 1`. No measured value.
-/

namespace QOU.Nuclear.NPChargeSymmetryTheta
open Matrix

variable {R : Type*} [CommRing R]

def S0 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q, 0, 0, 0, 0, 0, 0, 0; 0, q, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 0, 1, 0, q - qi, 0, 0, 0; 0, 0, 0, 1, 0, q - qi, 0, 0; 0, 0, 0, 0, 0, 0, q, 0; 0, 0, 0, 0, 0, 0, 0, q]

def S1 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q, 0, 0, 0, 0, 0, 0, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 1, q - qi, 0, 0, 0, 0, 0; 0, 0, 0, q, 0, 0, 0, 0; 0, 0, 0, 0, q, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 0, 0, 0, 0, 1, q - qi, 0; 0, 0, 0, 0, 0, 0, 0, q]

def S0i (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![qi, 0, 0, 0, 0, 0, 0, 0; 0, qi, 0, 0, 0, 0, 0, 0; 0, 0, qi - q, 0, 1, 0, 0, 0; 0, 0, 0, qi - q, 0, 1, 0, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, qi, 0; 0, 0, 0, 0, 0, 0, 0, qi]

def S1i (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![qi, 0, 0, 0, 0, 0, 0, 0; 0, qi - q, 1, 0, 0, 0, 0, 0; 0, 1, 0, 0, 0, 0, 0, 0; 0, 0, 0, qi, 0, 0, 0, 0; 0, 0, 0, 0, qi, 0, 0, 0; 0, 0, 0, 0, 0, qi - q, 1, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 0, 0, 0, 0, 0, 0, qi]

def K3 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  Matrix.diagonal ![qi ^ 3, qi, qi, q, qi, q, q, q ^ 3]

def K3i (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  Matrix.diagonal ![q ^ 3, q, q, qi, q, qi, qi, qi ^ 3]

def G : Matrix (Fin 8) (Fin 8) R :=
  !![0, 0, 0, 0, 0, 0, 0, 1; 0, 0, 0, 1, 0, 0, 0, 0; 0, 0, 0, 0, 0, 1, 0, 0; 0, 1, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 0, 1, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 1, 0, 0, 0, 0, 0, 0, 0]

def A01 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^2, 0, 0, 0, 0, 0, 0, 0; 0, 0, q, 0, 0, 0, 0, 0; 0, 0, 0, 0, q, 0, 0, 0; 0, 0, 0, 0, 0, 0, 1, 0; 0, 1, q - qi, 0, q^2 - q*qi, 0, 0, 0; 0, 0, 0, q, 0, 0, q - qi, 0; 0, 0, 0, 0, 0, q, q^2 - q*qi, 0; 0, 0, 0, 0, 0, 0, 0, q^2]

def B10 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^2, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, 1, 0, 0, 0; 0, q, 0, 0, q - qi, 0, 0, 0; 0, 0, 0, 0, 0, q, 0, 0; 0, 0, q, 0, q^2 - q*qi, 0, 0, 0; 0, 0, 0, 0, 0, 0, q, 0; 0, 0, 0, 1, 0, q - qi, q^2 - q*qi, 0; 0, 0, 0, 0, 0, 0, 0, q^2]

def Dl (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  !![q^3, 0, 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, q, 0, 0, 0; 0, 0, q, 0, q^2 - q*qi, 0, 0, 0; 0, 0, 0, 0, 0, 0, q, 0; 0, q, q^2 - q*qi, 0, q^3 - 2*q^2*qi + q*qi^2 + q - qi, 0, 0, 0; 0, 0, 0, 0, 0, q, q^2 - q*qi, 0; 0, 0, 0, q, 0, q^2 - q*qi, q^3 - q^2*qi, 0; 0, 0, 0, 0, 0, 0, 0, q^3]

/-- Weight `2·#d − 3` of basis vector `i` (the `K^{⊗3}` exponent). -/
def wt : Fin 8 → ℤ := ![-3, -1, -1, 1, -1, 1, 1, 3]

/-- Weight-space projector `P_μ` onto `W_μ`. -/
def P (μ : ℤ) : Matrix (Fin 8) (Fin 8) R := Matrix.diagonal fun i => if wt i = μ then 1 else 0

/-! ### Explicit entrywise identities (one matrix product per lemma). -/

/-- Entry evaluation: one 8-term product sum, then literal lookup. -/
macro "mat_eval" : tactic => `(tactic|
  (ext i j; simp only [Matrix.mul_apply, Fin.sum_univ_eight, Matrix.one_apply]
   fin_cases i <;> fin_cases j <;>
    simp only [S0, S1, S0i, S1i, G, A01, B10, Dl, Matrix.of_apply, Matrix.cons_val, Fin.isValue,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, mul_zero, zero_mul, add_zero, zero_add, mul_one,
      one_mul, if_true, if_false, Fin.reduceEq, ite_true, ite_false, eq_self_iff_true]))

/-- Diagonal-side evaluation (no sums). -/
macro "diag_eval" : tactic => `(tactic|
  (ext i j; simp only [K3, K3i, P, Matrix.mul_diagonal, Matrix.diagonal_mul]
   fin_cases i <;> fin_cases j <;>
    simp only [S0, S1, G, wt, Matrix.of_apply, Matrix.cons_val, Fin.isValue,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, mul_zero, zero_mul, mul_one, one_mul]))

section Explicit
variable (q qi : R)

set_option maxHeartbeats 4000000 in
theorem S0_S1 : S0 q qi * S1 q qi = A01 q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_S0 : S1 q qi * S0 q qi = B10 q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem A01_S0 : A01 q qi * S0 q qi = Dl q qi := by
  mat_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem B10_S1 (hq : q * qi = 1) : B10 q qi * S1 q qi = Dl q qi := by
  mat_eval <;>
    first | rfl | ring1 | linear_combination (q - qi) * hq | linear_combination (qi - q) * hq

/-- Braid relation on `V^{⊗3}` (uses `q * qi = 1`). -/
theorem braid (hq : q * qi = 1) :
    S0 q qi * S1 q qi * S0 q qi = S1 q qi * S0 q qi * S1 q qi := by
  rw [S0_S1, A01_S0, S1_S0, B10_S1 q qi hq]

set_option maxHeartbeats 4000000 in
theorem S0_S0i (hq : q * qi = 1) : S0 q qi * S0i q qi = 1 := by
  mat_eval <;> first | rfl | ring1 | linear_combination hq

set_option maxHeartbeats 4000000 in
theorem S0i_S0 (hq : q * qi = 1) : S0i q qi * S0 q qi = 1 := by
  mat_eval <;> first | rfl | ring1 | linear_combination hq

set_option maxHeartbeats 4000000 in
theorem S1_S1i (hq : q * qi = 1) : S1 q qi * S1i q qi = 1 := by
  mat_eval <;> first | rfl | ring1 | linear_combination hq

set_option maxHeartbeats 4000000 in
theorem S1i_S1 (hq : q * qi = 1) : S1i q qi * S1 q qi = 1 := by
  mat_eval <;> first | rfl | ring1 | linear_combination hq

set_option maxHeartbeats 4000000 in
/-- `F·ρ` conjugates `σ0` to `σ1` (2-strand `(F⊗F)Ř(F⊗F) = PŘP`, lifted). -/
theorem G_S0 : G * S0 q qi = S1 q qi * G := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem G_S1 : G * S1 q qi = S0 q qi * G := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem G_G : (G : Matrix (Fin 8) (Fin 8) R) * G = 1 := by
  mat_eval

set_option maxHeartbeats 4000000 in
theorem S0_K : S0 q qi * K3 q qi = K3 q qi * S0 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_K : S1 q qi * K3 q qi = K3 q qi * S1 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S0_Ki : S0 q qi * K3i q qi = K3i q qi * S0 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
theorem S1_Ki : S1 q qi * K3i q qi = K3i q qi * S1 q qi := by
  diag_eval <;> ring1

set_option maxHeartbeats 4000000 in
/-- Spin flip ∘ reversal inverts the charge grading. -/
theorem G_K : G * K3 q qi = K3i q qi * G := by
  diag_eval

theorem K_Ki (hq : q * qi = 1) : K3 q qi * K3i q qi = 1 := by
  rw [K3, K3i, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1; funext i; fin_cases i <;>
    simp only [Matrix.cons_val, Fin.isValue, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
    first | ring1 | linear_combination hq | linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1) * hq

set_option maxHeartbeats 4000000 in
theorem S0_P (μ : ℤ) : S0 q qi * P μ = P μ * S0 q qi := by
  diag_eval <;> first | rfl | ring1

set_option maxHeartbeats 4000000 in
theorem S1_P (μ : ℤ) : S1 q qi * P μ = P μ * S1 q qi := by
  diag_eval <;> first | rfl | ring1

set_option maxHeartbeats 4000000 in
theorem G_P (μ : ℤ) : G * P μ = (P (-μ) : Matrix (Fin 8) (Fin 8) R) * G := by
  diag_eval <;> first | rfl | ring1 | (split_ifs <;> first | rfl | ring1 | (exfalso; omega))

end Explicit

/-! ### Θ = Δ·F·ρ: assembled statements. -/

section Theta
variable (q qi : R)

/-- `Θ = σ0 σ1 σ0 · (F ρ)`. -/
def Θ : Matrix (Fin 8) (Fin 8) R := S0 q qi * S1 q qi * S0 q qi * G
/-- Its inverse `(F ρ) · σ0⁻¹ σ1⁻¹ σ0⁻¹`. -/
def Θi : Matrix (Fin 8) (Fin 8) R := G * S0i q qi * S1i q qi * S0i q qi

theorem Θ_Θi (hq : q * qi = 1) : Θ q qi * Θi q qi = 1 := by
  simp only [Θ, Θi, mul_assoc]
  rw [← mul_assoc G G, G_G, one_mul, ← mul_assoc (S0 q qi) (S0i q qi), S0_S0i q qi hq, one_mul,
    ← mul_assoc (S1 q qi) (S1i q qi), S1_S1i q qi hq, one_mul, S0_S0i q qi hq]

theorem Θi_Θ (hq : q * qi = 1) : Θi q qi * Θ q qi = 1 := by
  simp only [Θ, Θi, mul_assoc]
  rw [← mul_assoc (S0i q qi) (S0 q qi), S0i_S0 q qi hq, one_mul,
    ← mul_assoc (S1i q qi) (S1 q qi), S1i_S1 q qi hq, one_mul,
    ← mul_assoc (S0i q qi) (S0 q qi), S0i_S0 q qi hq, one_mul, G_G]

/-- **Θ commutes with σ0.** -/
theorem Θ_S0 (hq : q * qi = 1) : Θ q qi * S0 q qi = S0 q qi * Θ q qi := by
  unfold Θ
  calc S0 q qi * S1 q qi * S0 q qi * G * S0 q qi
      = S0 q qi * S1 q qi * S0 q qi * S1 q qi * G := by rw [mul_assoc _ G, G_S0, ← mul_assoc]
    _ = S0 q qi * (S1 q qi * S0 q qi * S1 q qi) * G := by simp only [mul_assoc]
    _ = S0 q qi * (S0 q qi * S1 q qi * S0 q qi * G) := by rw [← braid q qi hq]; simp only [mul_assoc]

/-- **Θ commutes with σ1.** -/
theorem Θ_S1 (hq : q * qi = 1) : Θ q qi * S1 q qi = S1 q qi * Θ q qi := by
  unfold Θ
  calc S0 q qi * S1 q qi * S0 q qi * G * S1 q qi
      = S0 q qi * S1 q qi * S0 q qi * S0 q qi * G := by rw [mul_assoc _ G, G_S1, ← mul_assoc]
    _ = (S1 q qi * S0 q qi * S1 q qi) * S0 q qi * G := by rw [braid q qi hq]
    _ = S1 q qi * (S0 q qi * S1 q qi * S0 q qi * G) := by simp only [mul_assoc]

/-- **Θ maps `W_μ` onto `W_{−μ}`:** `Θ P_μ = P_{−μ} Θ` (so `Θ P_μ Θ⁻¹ = P_{−μ}`). -/
theorem Θ_P (μ : ℤ) : Θ q qi * P μ = P (-μ) * Θ q qi := by
  unfold Θ
  simp only [mul_assoc]
  rw [G_P, ← mul_assoc (S0 q qi) (P (-μ)), S0_P, mul_assoc, ← mul_assoc (S1 q qi) (P (-μ)), S1_P,
    mul_assoc, ← mul_assoc (S0 q qi) (P (-μ)), S0_P]
  simp only [mul_assoc]

theorem Θ_P_conj (hq : q * qi = 1) (μ : ℤ) : Θ q qi * P μ * Θi q qi = P (-μ) := by
  rw [Θ_P, mul_assoc, Θ_Θi q qi hq, mul_one]

/-- **Θ inverts `K^{⊗3}`:** `Θ K = K⁻¹ Θ`. -/
theorem Θ_K : Θ q qi * K3 q qi = K3i q qi * Θ q qi := by
  unfold Θ
  simp only [mul_assoc]
  rw [G_K, ← mul_assoc (S0 q qi) (K3i q qi), S0_Ki, mul_assoc, ← mul_assoc (S1 q qi) (K3i q qi),
    S1_Ki, mul_assoc, ← mul_assoc (S0 q qi) (K3i q qi), S0_Ki]
  simp only [mul_assoc]

/-- `Θ K^{⊗3} Θ⁻¹ = (K^{⊗3})⁻¹`, with `K3i` the two-sided inverse of `K3`. -/
theorem Θ_K_conj (hq : q * qi = 1) :
    Θ q qi * K3 q qi * Θi q qi = K3i q qi ∧ K3 q qi * K3i q qi = 1 := by
  refine ⟨?_, K_Ki q qi hq⟩
  rw [Θ_K, mul_assoc, Θ_Θi q qi hq, mul_one]

end Theta
end QOU.Nuclear.NPChargeSymmetryTheta

