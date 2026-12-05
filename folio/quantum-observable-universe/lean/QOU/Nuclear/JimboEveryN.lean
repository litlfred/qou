/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.SpectralDualityTransfer

/-!
# Jucys–Murphy = Casimir difference on `V^{⊗n}`, every `n`

Bean `qou-brng`. Any commutative ring `R`, `q : Rˣ`, any `R`-algebra `A`. No `sorry`, no `ℝ`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.JimboEveryN

open Matrix QOU.Nuclear.TwoRowSpinDuality

variable {R : Type u} [CommRing R] (q : Rˣ)

/-- `U_q(sl₂)` acting on a module, recorded by the images of `E, F, K, K⁻¹` in an `R`-algebra `A`. -/
structure UqRep (A : Type*) [Ring A] [Algebra R A] where
  E : A
  F : A
  K : A
  Ki : A
  K_Ki : K * Ki = 1
  Ki_K : Ki * K = 1
  K_E : K * E = qp q 2 • (E * K)
  K_F : K * F = qp q (-2) • (F * K)

variable {q}
variable {A : Type*} [Ring A] [Algebra R A]

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := qp q 1 - qp q (-1)

/-- The cleared Casimir `(q − q⁻¹)² F E + q K + q⁻¹ K⁻¹`. -/
def UqRep.cas (ρ : UqRep q A) : A :=
  hq q ^ 2 • (ρ.F * ρ.E) + qp q 1 • ρ.K + qp q (-1) • ρ.Ki

/-- `x ↦ x ⊗ 1` on `M ⊗ V`, as a block-diagonal `2 × 2` matrix. -/
def diag2 (a : A) : Matrix (Fin 2) (Fin 2) A := !![a, 0; 0, a]

/-- The double braiding `R₂₁R` on `M ⊗ V` in blocks (`V`-index outside):
`[[K + q⁻¹h² FE, q⁻¹h F], [h K⁻¹E, K⁻¹]]`. -/
def UqRep.dbl (ρ : UqRep q A) : Matrix (Fin 2) (Fin 2) A :=
  !![ρ.K + (qp q (-1) * hq q ^ 2) • (ρ.F * ρ.E), (qp q (-1) * hq q) • ρ.F;
     hq q • (ρ.Ki * ρ.E), ρ.Ki]

theorem qp_one_mul_neg (q : Rˣ) : qp q 1 * qp q (-1) = (1 : R) := by
  rw [mul_comm]; exact qp_neg_mul q 1

theorem qp_two_eq (q : Rˣ) : qp q 2 = (qp q 1 : R) ^ 2 := by
  rw [show (2 : ℤ) = 1 + 1 by norm_num, qp_add]; ring

theorem qp_neg_two_eq (q : Rˣ) : qp q (-2) = (qp q (-1) : R) ^ 2 := by
  rw [show (-2 : ℤ) = -1 + -1 by norm_num, qp_add]; ring

/-- **`M ⊗ V`**: the coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K) = K ⊗ K`,
written as `2 × 2` blocks over `End M` (`V`-index outside). -/
def UqRep.tensorV (ρ : UqRep q A) : UqRep q (Matrix (Fin 2) (Fin 2) A) where
  E := !![qp q 1 • ρ.E, 1; 0, qp q (-1) • ρ.E]
  F := !![ρ.F, 0; ρ.Ki, ρ.F]
  K := !![qp q 1 • ρ.K, 0; 0, qp q (-1) • ρ.K]
  Ki := !![qp q (-1) • ρ.Ki, 0; 0, qp q 1 • ρ.Ki]
  K_Ki := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, ρ.K_Ki, smul_smul, hxy, hyx]
  Ki_K := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, ρ.Ki_K, smul_smul, hxy, hyx]
  K_E := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, ρ.K_E, qp_two_eq, smul_smul]
    all_goals first
      | (congr 1; ring1; done)
      | (congr 1; linear_combination (-(qp q 1)) * hxy; done)
      | (rw [ρ.K_Ki, ρ.Ki_K]; congr 1; linear_combination (-(qp q (-1))) * hxy; done)
  K_F := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, ρ.K_F, qp_neg_two_eq, smul_smul]
    all_goals first
      | (congr 1; ring1; done)
      | (congr 1; linear_combination (-(qp q 1)) * hxy; done)
      | (rw [ρ.K_Ki, ρ.Ki_K]; congr 1; linear_combination (-(qp q (-1))) * hxy; done)

/-- **Step A: the Jucys–Murphy step is a Casimir difference, for every module.** On `M ⊗ V`,
`(q² − 1)·R₂₁R = Δ(C) − q⁻¹·(C ⊗ 1)`. -/
theorem dbl_spec (ρ : UqRep q A) :
    (qp q 2 - 1) • ρ.dbl = ρ.tensorV.cas - qp q (-1) • diag2 ρ.cas := by
  have hxy := qp_one_mul_neg q
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [UqRep.dbl, UqRep.cas, UqRep.tensorV, diag2, hq, Matrix.mul_apply, Fin.sum_univ_two,
      qp_two_eq, smul_smul, smul_add, smul_sub, mul_add, add_mul, smul_mul_assoc, mul_smul_comm]
  all_goals match_scalars <;> grind

/-- The Hecke generator `Ř` on the last two tensor factors of `M ⊗ V ⊗ V` (outer index = last
factor, inner = middle factor). -/
def rcheck3 : Matrix (Fin 2) (Fin 2) (Matrix (Fin 2) (Fin 2) A) :=
  !![!![algebraMap R A (qp q 1), 0; 0, algebraMap R A (hq q)], !![0, 0; 1, 0];
     !![0, 1; 0, 0], !![0, 0; 0, algebraMap R A (qp q 1)]]

set_option maxHeartbeats 4000000 in
/-- **Step B: the Hecke conjugation step.** Conjugating the double braiding on `M ⊗ V` (extended
by `1` on the last factor) by `Ř` on the last two factors gives `q` times the double braiding of
`M ⊗ V` against the last `V`. -/
theorem stepB (ρ : UqRep q A) :
    rcheck3 (q := q) (A := A) * diag2 ρ.dbl * rcheck3 (q := q) (A := A) = qp q 1 • ρ.tensorV.dbl := by
  have hxy := qp_one_mul_neg q
  ext i j a b; fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
    simp [rcheck3, UqRep.dbl, UqRep.tensorV, diag2, hq, Matrix.mul_apply, Fin.sum_univ_two,
      smul_smul, smul_add, smul_sub, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
      Algebra.algebraMap_eq_smul_one]
  all_goals match_scalars <;> grind

/-! ### Step C: the tower `V^{⊗n}` and the telescoped operator identity -/

theorem diag2_one : diag2 (1 : A) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [diag2]

theorem diag2_add (a b : A) : diag2 (a + b) = diag2 a + diag2 b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [diag2]

theorem diag2_sub (a b : A) : diag2 (a - b) = diag2 a - diag2 b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [diag2]

theorem diag2_smul (c : R) (a : A) : diag2 (c • a) = c • diag2 a := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [diag2]

variable (R q) in
/-- A level of the tower: an `R`-algebra carrying a `U_q(sl₂)` representation. -/
structure Level where
  A : Type u
  [ring : Ring A]
  [alg : Algebra R A]
  ρ : UqRep q A

attribute [instance] Level.ring Level.alg

/-- The trivial representation `L(0)` on `R`. -/
def trivialRep : UqRep q R where
  E := 0
  F := 0
  K := 1
  Ki := 1
  K_Ki := by simp
  Ki_K := by simp
  K_E := by simp
  K_F := by simp

/-- `M ↦ M ⊗ V`. -/
def Level.succ (X : Level R q) : Level R q where
  A := Matrix (Fin 2) (Fin 2) X.A
  ρ := X.ρ.tensorV

variable (q) in
/-- The tower: level `n` is `End(V^{⊗n})` with the tensor-power representation. -/
def tower : ℕ → Level R q
  | 0 => ⟨R, trivialRep⟩
  | n + 1 => (tower n).succ

/-- One Hecke step on a level: `L ↦ Ř (L ⊗ 1) Ř`. -/
def Level.stepL (X : Level R q) (L : Matrix (Fin 2) (Fin 2) X.A) :
    Matrix (Fin 2) (Fin 2) (Matrix (Fin 2) (Fin 2) X.A) :=
  rcheck3 (q := q) * diag2 L * rcheck3 (q := q)

/-- One summation step on a level: `J ↦ J ⊗ 1 + L`. -/
def Level.addJ (X : Level R q) (J : X.A) (L : Matrix (Fin 2) (Fin 2) X.A) :
    Matrix (Fin 2) (Fin 2) X.A :=
  diag2 J + L

theorem Level.stepL_smul_dbl (X : Level R q) (c : R) :
    X.stepL (c • X.ρ.dbl) = (c * qp q 1) • X.ρ.tensorV.dbl := by
  rw [Level.stepL, diag2_smul, Matrix.mul_smul, Matrix.smul_mul, stepB, smul_smul]

theorem Level.addJ_spec (X : Level R q) (m : ℤ) (J : X.A)
    (h : (qp q 2 - 1) • J + (1 + qp q (-2) : R) • (1 : X.A) = qp q (m - 1) • X.ρ.cas) :
    (qp q 2 - 1) • X.addJ J (qp q m • X.ρ.dbl) + (1 + qp q (-2) : R) • (1 : Matrix (Fin 2) (Fin 2) X.A) =
      qp q m • X.ρ.tensorV.cas := by
  have hA := dbl_spec X.ρ
  have hm' : qp q (m - 1) = qp q m * qp q (-1) := by rw [← qp_add]; congr 1
  have key : (qp q 2 - 1) • diag2 J + (1 + qp q (-2) : R) • (1 : Matrix (Fin 2) (Fin 2) X.A) =
      (qp q m * qp q (-1)) • diag2 X.ρ.cas := by
    rw [← diag2_one, ← diag2_smul, ← diag2_smul, ← diag2_add, h, diag2_smul, hm']
  rw [Level.addJ, smul_add, smul_smul, mul_comm, ← smul_smul, hA, smul_sub, smul_smul]
  linear_combination (norm := module) key

variable (q) in
/-- **The Jucys–Murphy elements, Hecke side.** `L_1 = 1` on `V`, and
`L_{n+2} = Ř_{n+1} (L_{n+1} ⊗ 1) Ř_{n+1}` on `V^{⊗(n+2)}`. -/
def jmL : (n : ℕ) → (tower q (n + 1)).A
  | 0 => (1 : Matrix (Fin 2) (Fin 2) R)
  | n + 1 => (tower q n).stepL (jmL n)

/-- **Every Jucys–Murphy element is a double braiding:** `L_{n+1} = q^n · R₂₁R` on
`V^{⊗n} ⊗ V`. -/
theorem jmL_eq (n : ℕ) : jmL q n = qp q n • (tower q n).ρ.dbl := by
  induction n with
  | zero =>
    show (1 : Matrix (Fin 2) (Fin 2) R) = qp q 0 • (trivialRep (q := q)).dbl
    ext i j; fin_cases i <;> fin_cases j <;> simp [UqRep.dbl, trivialRep]
  | succ n ih =>
    have e := (tower q n).stepL_smul_dbl (qp q n)
    rw [← qp_add] at e
    show (tower q n).stepL (jmL q n) = _
    rw [ih]; exact e.trans (by push_cast; rfl)

variable (q) in
/-- The Jucys–Murphy sum `J_n = L_1 + ⋯ + L_n` on `V^{⊗n}`. -/
def jmJ : (n : ℕ) → (tower q n).A
  | 0 => (0 : R)
  | n + 1 => (tower q n).addJ (jmJ n) (jmL q n)

/-- **The spectral relation, unconditionally, for every `n`.** On `V^{⊗n}`,
`(q² − 1) J + (1 + q⁻²) = q^{n−1} C`. This is the operator form `jm_casimir_operator` that
`TwoRowJimboData` derived from the assumed isotypic decomposition; here it is proved from the
`U_q(sl₂)` relations and the Hecke recursion alone. -/
theorem jm_casimir_every_n (n : ℕ) :
    (qp q 2 - 1) • jmJ q n + (1 + qp q (-2) : R) • (1 : (tower q n).A) =
      qp q ((n : ℤ) - 1) • (tower q n).ρ.cas := by
  have hxy := qp_one_mul_neg q
  induction n with
  | zero =>
    show (qp q 2 - 1) • (0 : R) + (1 + qp q (-2) : R) • (1 : R) =
      qp q ((0 : ℤ) - 1) • (trivialRep (q := q)).cas
    simp only [UqRep.cas, trivialRep, qp_two_eq, qp_neg_two_eq, smul_eq_mul, mul_zero,
      mul_one, zero_add, hq]
    grind
  | succ n ih =>
    have e := (tower q n).addJ_spec (n : ℤ) (jmJ q n) ih
    show (qp q 2 - 1) • (tower q n).addJ (jmJ q n) (jmL q n) + _ = _
    rw [jmL_eq]
    exact e.trans (by rw [show ((n + 1 : ℕ) : ℤ) - 1 = n by push_cast; ring]; rfl)

end QOU.Nuclear.JimboEveryN