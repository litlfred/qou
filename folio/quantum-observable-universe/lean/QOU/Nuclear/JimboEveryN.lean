/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Lagrange
import QOU.Nuclear.SpectralDualityTransfer
import QOU.Core.TwoBlockUnits

/-!
# Jucys–Murphy = Casimir difference on `V^{⊗n}`, every `n`

Bean `qou-brng`. Any commutative ring `R`, `q : Rˣ`, any `R`-algebra `A`. No `sorry`, no `ℝ`.

The step `M ↦ M ⊗ V` is stated for any doubling `S : Doubling A B` (matrix units over `A`,
`QOU.Core.TwoBlock`), with no basis: `End_A(A²)`, `A ⊗ End V` and `2 × 2` blocks are all
instances. Only the tower itself picks one, the coordinate doubling `blocks2`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.JimboEveryN

open QOU.Nuclear.TwoRowSpinDuality QOU.Core.TwoBlock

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

section Tower

variable {q}
variable {A : Type*} [Ring A] [Algebra R A]
variable {B : Type*} [Ring B] [Algebra R B] (S : Doubling (R := R) A B)

/-- `h = q − q⁻¹`. -/
def hq (q : Rˣ) : R := qp q 1 - qp q (-1)

/-- The cleared Casimir `(q − q⁻¹)² F E + q K + q⁻¹ K⁻¹`. -/
def UqRep.cas (ρ : UqRep q A) : A :=
  hq q ^ 2 • (ρ.F * ρ.E) + qp q 1 • ρ.K + qp q (-1) • ρ.Ki

/-- The double braiding `R₂₁R` on `M ⊗ V` in blocks (`V`-index outside):
`[[K + q⁻¹h² FE, q⁻¹h F], [h K⁻¹E, K⁻¹]]`. -/
def UqRep.dbl (ρ : UqRep q A) : B :=
  S.blk (ρ.K + (qp q (-1) * hq q ^ 2) • (ρ.F * ρ.E)) ((qp q (-1) * hq q) • ρ.F)
    (hq q • (ρ.Ki * ρ.E)) ρ.Ki

theorem qp_one_mul_neg (q : Rˣ) : qp q 1 * qp q (-1) = (1 : R) := by
  rw [mul_comm]; exact qp_neg_mul q 1

theorem qp_two_eq (q : Rˣ) : qp q 2 = (qp q 1 : R) ^ 2 := by
  rw [show (2 : ℤ) = 1 + 1 by norm_num, qp_add]; ring

theorem qp_neg_two_eq (q : Rˣ) : qp q (-2) = (qp q (-1) : R) ^ 2 := by
  rw [show (-2 : ℤ) = -1 + -1 by norm_num, qp_add]; ring

/-- **`M ⊗ V`**: the coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K) = K ⊗ K`,
written in the blocks of a doubling of `End M` (`V`-index outside). -/
def UqRep.tensorV (ρ : UqRep q A) : UqRep q B where
  E := S.blk (qp q 1 • ρ.E) 1 0 (qp q (-1) • ρ.E)
  F := S.blk ρ.F 0 ρ.Ki ρ.F
  K := S.blk (qp q 1 • ρ.K) 0 0 (qp q (-1) • ρ.K)
  Ki := S.blk (qp q (-1) • ρ.Ki) 0 0 (qp q 1 • ρ.Ki)
  K_Ki := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    rw [S.blk_mul, S.one_eq_blk]
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [ρ.K_Ki, smul_smul, hxy, hyx]
  Ki_K := by
    have hxy := qp_one_mul_neg q
    have hyx : qp q (-1) * qp q 1 = (1 : R) := by rw [mul_comm]; exact hxy
    rw [S.blk_mul, S.one_eq_blk]
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [ρ.Ki_K, smul_smul, hxy, hyx]
  K_E := by
    have hxy := qp_one_mul_neg q
    rw [S.blk_mul, S.blk_mul, S.blk_smul]
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [ρ.K_E, qp_two_eq, smul_smul]
    all_goals first
      | (congr 1; ring1; done)
      | (congr 1; linear_combination (-(qp q 1)) * hxy; done)
      | (rw [ρ.K_Ki, ρ.Ki_K]; congr 1; linear_combination (-(qp q (-1))) * hxy; done)
  K_F := by
    have hxy := qp_one_mul_neg q
    rw [S.blk_mul, S.blk_mul, S.blk_smul]
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [ρ.K_F, qp_neg_two_eq, smul_smul]
    all_goals first
      | (congr 1; ring1; done)
      | (congr 1; linear_combination (-(qp q 1)) * hxy; done)
      | (rw [ρ.K_Ki, ρ.Ki_K]; congr 1; linear_combination (-(qp q (-1))) * hxy; done)

/-- **Step A: the Jucys–Murphy step is a Casimir difference, for every module.** On `M ⊗ V`,
`(q² − 1)·R₂₁R = Δ(C) − q⁻¹·(C ⊗ 1)`. -/
theorem dbl_spec (ρ : UqRep q A) :
    (qp q 2 - 1) • ρ.dbl S = (ρ.tensorV S).cas - qp q (-1) • S.ι ρ.cas := by
  have hxy := qp_one_mul_neg q
  simp only [UqRep.dbl, UqRep.cas, UqRep.tensorV, S.blk_mul, S.blk_smul, S.blk_add, S.blk_sub,
    S.ι_eq_blk]
  refine S.blk_congr ?_ ?_ ?_ ?_ <;>
    simp [hq, qp_two_eq, smul_smul, smul_add, smul_sub, mul_add, add_mul, smul_mul_assoc,
      mul_smul_comm]
  all_goals match_scalars <;> grind

variable {C : Type*} [Ring C] [Algebra R C] (S₂ : Doubling (R := R) B C)

/-- The Hecke generator `Ř` on the last two tensor factors of `M ⊗ V ⊗ V` (outer index = last
factor, inner = middle factor). -/
def rcheck3 : C :=
  S₂.blk (S.blk (algebraMap R A (qp q 1)) 0 0 (algebraMap R A (hq q))) (S.blk 0 0 1 0)
    (S.blk 0 1 0 0) (S.blk 0 0 0 (algebraMap R A (qp q 1)))

set_option maxHeartbeats 4000000 in
/-- **Step B: the Hecke conjugation step.** Conjugating the double braiding on `M ⊗ V` (extended
by `1` on the last factor) by `Ř` on the last two factors gives `q` times the double braiding of
`M ⊗ V` against the last `V`. -/
theorem stepB (ρ : UqRep q A) :
    rcheck3 (q := q) S S₂ * S₂.ι (ρ.dbl S) * rcheck3 (q := q) S S₂ =
      qp q 1 • (ρ.tensorV S).dbl S₂ := by
  have hxy := qp_one_mul_neg q
  simp only [rcheck3, UqRep.dbl, UqRep.tensorV, S₂.ι_eq_blk, S₂.blk_mul, S₂.blk_smul]
  refine S₂.blk_congr ?_ ?_ ?_ ?_ <;>
    simp only [S.blk_mul, S.blk_smul, S.blk_add, S.blk_sub, mul_zero, zero_mul, add_zero,
      zero_add, mul_one, one_mul, smul_zero, sub_zero] <;>
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
    simp [hq, smul_smul, smul_add, smul_sub, mul_add, add_mul, smul_mul_assoc, mul_smul_comm,
      Algebra.algebraMap_eq_smul_one]
  all_goals match_scalars <;> grind

/-! ### Step C: the tower `V^{⊗n}` and the telescoped operator identity -/

variable (R) in
/-- The coordinate doubling: `2 × 2` blocks over `A`, with matrix units and entry maps. This is
the only place the tower picks a basis. -/
def blocks2 (A : Type*) [Ring A] [Algebra R A] : Doubling (R := R) A (Matrix (Fin 2) (Fin 2) A) where
  ι :=
    { toFun := fun a => !![a, 0; 0, a]
      map_one' := by ext i j; fin_cases i <;> fin_cases j <;> rfl
      map_mul' := fun a b => by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
      map_zero' := by ext i j; fin_cases i <;> fin_cases j <;> rfl
      map_add' := fun a b => by ext i j; fin_cases i <;> fin_cases j <;> simp
      commutes' := fun r => by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [Matrix.algebraMap_eq_diagonal, Matrix.diagonal] }
  u00 := !![1, 0; 0, 0]
  u01 := !![0, 1; 0, 0]
  u10 := !![0, 0; 1, 0]
  u11 := !![0, 0; 0, 1]
  c00 a := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  c01 a := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  c10 a := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  c11 a := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0000 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0001 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0010 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0011 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0100 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0101 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0110 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m0111 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1000 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1001 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1010 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1011 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1100 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1101 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1110 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  m1111 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  sum_one := by ext i j; fin_cases i <;> fin_cases j <;> simp
  e00 := Matrix.entryAddMonoidHom A 0 0
  e01 := Matrix.entryAddMonoidHom A 0 1
  e10 := Matrix.entryAddMonoidHom A 1 0
  e11 := Matrix.entryAddMonoidHom A 1 1
  decomp x := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  e00_blk a b c d := by simp [Matrix.mul_apply, Fin.sum_univ_two]
  e01_blk a b c d := by simp [Matrix.mul_apply, Fin.sum_univ_two]
  e10_blk a b c d := by simp [Matrix.mul_apply, Fin.sum_univ_two]
  e11_blk a b c d := by simp [Matrix.mul_apply, Fin.sum_univ_two]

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

/-- `M ↦ M ⊗ V`, on the coordinate doubling. -/
def Level.succ (X : Level R q) : Level R q where
  A := Matrix (Fin 2) (Fin 2) X.A
  ρ := X.ρ.tensorV (blocks2 R X.A)

/-- The doubling that carries a level to the next. -/
def Level.D (X : Level R q) : Doubling (R := R) X.A X.succ.A := blocks2 R X.A

theorem Level.succ_ρ (X : Level R q) : X.succ.ρ = X.ρ.tensorV X.D := rfl

variable (q) in
/-- The tower: level `n` is `End(V^{⊗n})` with the tensor-power representation. -/
def tower : ℕ → Level R q
  | 0 => ⟨R, trivialRep⟩
  | n + 1 => (tower n).succ

/-- One Hecke step on a level: `L ↦ Ř (L ⊗ 1) Ř`. -/
def Level.stepL (X : Level R q) (L : X.succ.A) : X.succ.succ.A :=
  rcheck3 (q := q) X.D X.succ.D * X.succ.D.ι L * rcheck3 (q := q) X.D X.succ.D

/-- One summation step on a level: `J ↦ J ⊗ 1 + L`. -/
def Level.addJ (X : Level R q) (J : X.A) (L : X.succ.A) : X.succ.A :=
  X.D.ι J + L

theorem Level.stepL_smul_dbl (X : Level R q) (c : R) :
    X.stepL (c • X.ρ.dbl X.D) = (c * qp q 1) • (X.ρ.tensorV X.D).dbl X.succ.D := by
  rw [Level.stepL, map_smul, mul_smul_comm, smul_mul_assoc, stepB, smul_smul]

theorem Level.addJ_spec (X : Level R q) (m : ℤ) (J : X.A)
    (h : (qp q 2 - 1) • J + (1 + qp q (-2) : R) • (1 : X.A) = qp q (m - 1) • X.ρ.cas) :
    (qp q 2 - 1) • X.addJ J (qp q m • X.ρ.dbl X.D) + (1 + qp q (-2) : R) • (1 : X.succ.A) =
      qp q m • (X.ρ.tensorV X.D).cas := by
  have hA := dbl_spec X.D X.ρ
  have hm' : qp q (m - 1) = qp q m * qp q (-1) := by rw [← qp_add]; congr 1
  have key : (qp q 2 - 1) • X.D.ι J + (1 + qp q (-2) : R) • (1 : X.succ.A) =
      (qp q m * qp q (-1)) • X.D.ι X.ρ.cas := by
    rw [← map_one X.D.ι, ← map_smul, ← map_smul, ← map_add, h, map_smul, hm']
  rw [Level.addJ, smul_add, smul_smul, mul_comm, ← smul_smul, hA, smul_sub, smul_smul]
  linear_combination (norm := module) key

variable (q) in
/-- **The Jucys–Murphy elements, Hecke side.** `L_1 = 1` on `V`, and
`L_{n+2} = Ř_{n+1} (L_{n+1} ⊗ 1) Ř_{n+1}` on `V^{⊗(n+2)}`. -/
def jmL : (n : ℕ) → (tower q (n + 1)).A
  | 0 => (1 : (tower q 1).A)
  | n + 1 => (tower q n).stepL (jmL n)

/-- **Every Jucys–Murphy element is a double braiding:** `L_{n+1} = q^n · R₂₁R` on
`V^{⊗n} ⊗ V`. -/
theorem jmL_eq (n : ℕ) : jmL q n = qp q n • (tower q n).ρ.dbl (tower q n).D := by
  induction n with
  | zero =>
    show (1 : (tower q 1).A) = qp q 0 • (trivialRep (q := q)).dbl (tower q 0).D
    rw [(tower q 0).D.one_eq_blk, UqRep.dbl, (tower q 0).D.blk_smul]
    refine (tower q 0).D.blk_congr ?_ ?_ ?_ ?_ <;> simp [trivialRep]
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


end Tower

/-! ### Step D: Lagrange idempotents in the Casimir, over a commutative ring

The points need only pairwise unit differences; no field is used. -/

section LagrangeIdem

open Polynomial

variable {S : Type*} [CommRing S] {B : Type*} [Ring B] [Algebra S B]

/-- **Vanishing at nodes.** A polynomial of degree `< m` vanishing at `m` points with pairwise
unit differences is zero. -/
theorem eq_zero_of_eval_nodes : ∀ (m : ℕ) (v : Fin m → S),
    (∀ i j, i ≠ j → IsUnit (v i - v j)) → ∀ p : S[X], p.natDegree < m →
      (∀ i, p.eval (v i) = 0) → p = 0
  | 0, _, _, _, hdeg, _ => absurd hdeg (Nat.not_lt_zero _)
  | m + 1, v, hd, p, hdeg, h => by
    by_cases h0 : p.natDegree = 0
    · rw [eq_C_of_natDegree_eq_zero h0] at h ⊢
      have := h 0
      rw [eval_C] at this
      rw [this, C_0]
    · cases subsingleton_or_nontrivial S with
      | inl _ => exact Subsingleton.elim _ _
      | inr _ => ?_
      have hroot : IsRoot p (v 0) := h 0
      have hfac := (mul_divByMonic_eq_iff_isRoot).mpr hroot
      have hdeg' : (p /ₘ (X - C (v 0))).natDegree < m := by
        rw [natDegree_divByMonic _ (monic_X_sub_C _), natDegree_X_sub_C]; omega
      have hz := eq_zero_of_eval_nodes m (fun i => v i.succ)
        (fun i j hij => hd _ _ (fun h' => hij (Fin.succ_injective _ h'))) _ hdeg' (fun i => by
          have hi := h i.succ
          rw [← hfac, eval_mul, eval_sub, eval_X, eval_C] at hi
          exact (IsUnit.mul_right_eq_zero (hd _ _ (Fin.succ_ne_zero i))).mp hi)
      rw [← hfac, hz, mul_zero]

variable {m : ℕ}

/-- `∏_{j ≠ i} (v_i − v_j)`. -/
def lagDen (v : Fin m → S) (i : Fin m) : S := ∏ j ∈ Finset.univ.erase i, (v i - v j)

theorem lagDen_isUnit (v : Fin m → S) (hd : ∀ i j, i ≠ j → IsUnit (v i - v j)) (i : Fin m) :
    IsUnit (lagDen v i) :=
  Finset.prod_induction _ IsUnit (fun _ _ ha hb => ha.mul hb) isUnit_one
    (fun _ hj => hd _ _ (Finset.ne_of_mem_erase hj).symm)

/-- The Lagrange basis polynomial at node `i`. -/
noncomputable def lagBasis (v : Fin m → S) (i : Fin m) : S[X] :=
  C (Ring.inverse (lagDen v i)) * Lagrange.nodal (Finset.univ.erase i) v

theorem eval_lagBasis_self (v : Fin m → S) (hd : ∀ i j, i ≠ j → IsUnit (v i - v j))
    (i : Fin m) : (lagBasis v i).eval (v i) = 1 := by
  rw [lagBasis, eval_mul, eval_C, Lagrange.eval_nodal]
  exact Ring.inverse_mul_cancel _ (lagDen_isUnit v hd i)

theorem eval_lagBasis_ne (v : Fin m → S) {i k : Fin m} (hik : i ≠ k) :
    (lagBasis v i).eval (v k) = 0 := by
  rw [lagBasis, eval_mul, eval_C, Lagrange.eval_nodal,
    Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hik.symm, Finset.mem_univ k⟩) (sub_self _), mul_zero]

theorem X_sub_C_mul_lagBasis (v : Fin m → S) (i : Fin m) :
    (X - C (v i)) * lagBasis v i = C (Ring.inverse (lagDen v i)) * Lagrange.nodal Finset.univ v := by
  rw [lagBasis, Lagrange.nodal_eq_mul_nodal_erase (Finset.mem_univ i)]; ring

theorem natDegree_nodal_le (s : Finset (Fin m)) (v : Fin m → S) :
    (Lagrange.nodal s v).natDegree ≤ s.card := by
  show (∏ i ∈ s, (X - C (v i))).natDegree ≤ s.card
  refine (natDegree_prod_le s (fun i => X - C (v i))).trans ?_
  have h1 : ∀ i ∈ s, (X - C (v i)).natDegree ≤ 1 := fun i _ => natDegree_X_sub_C_le (v i)
  exact (Finset.sum_le_card_nsmul s (fun i => (X - C (v i)).natDegree) 1 h1).trans
    (le_of_eq (by rw [smul_eq_mul, mul_one]))

theorem sum_lagBasis [NeZero m] (v : Fin m → S) (hd : ∀ i j, i ≠ j → IsUnit (v i - v j)) :
    ∑ i, lagBasis v i = 1 := by
  have hm : 0 < m := Nat.pos_of_ne_zero (NeZero.ne m)
  rw [← sub_eq_zero]
  refine eq_zero_of_eval_nodes m v hd _ ?_ (fun k => ?_)
  · refine (natDegree_sub_le _ _).trans_lt ?_
    rw [natDegree_one, max_lt_iff]
    refine ⟨lt_of_le_of_lt (natDegree_sum_le_of_forall_le _ _ (n := m - 1) (fun i _ => ?_)) ?_, hm⟩
    · refine (natDegree_C_mul_le _ _).trans ((natDegree_nodal_le _ v).trans ?_)
      simp
    · omega
  · rw [eval_sub, eval_one, eval_finset_sum, Finset.sum_eq_single k
      (fun i _ hik => eval_lagBasis_ne v hik) (fun h => absurd (Finset.mem_univ k) h),
      eval_lagBasis_self v hd, sub_self]

/-- The Lagrange spectral idempotents of `x` at the points `v`. -/
noncomputable def lagIdem (x : B) (v : Fin m → S) (i : Fin m) : B :=
  aeval x (lagBasis v i)

/-- **Evaluation on a spectral idempotent.** If the nodal polynomial kills `x`, then any
polynomial in `x` acts on the `i`-th idempotent by its value at `v i`. -/
theorem aeval_mul_lagIdem (x : B) (v : Fin m → S)
    (hnod : aeval x (Lagrange.nodal Finset.univ v) = 0) (p : S[X]) (i : Fin m) :
    aeval x p * lagIdem x v i = eval (v i) p • lagIdem x v i := by
  have hroot : IsRoot (p - C (eval (v i) p)) (v i) := by simp [IsRoot]
  have hd := (mul_divByMonic_eq_iff_isRoot).mpr hroot
  have h0 : aeval x (p - C (eval (v i) p)) * lagIdem x v i = 0 := by
    rw [lagIdem, ← map_mul, ← hd, mul_comm (X - C _), mul_assoc, X_sub_C_mul_lagBasis v i,
      map_mul, map_mul, hnod, mul_zero, mul_zero]
  rw [map_sub, aeval_C, sub_mul, sub_eq_zero] at h0
  rw [h0, Algebra.smul_def]

theorem lagIdem_complete [NeZero m] (x : B) (v : Fin m → S)
    (hd : ∀ i j, i ≠ j → IsUnit (v i - v j))
    (hnod : aeval x (Lagrange.nodal Finset.univ v) = 0) :
    CompleteOrthogonalIdempotents (lagIdem x v) where
  idem i := by
    show lagIdem x v i * lagIdem x v i = lagIdem x v i
    have h := aeval_mul_lagIdem x v hnod (lagBasis v i) i
    rwa [eval_lagBasis_self v hd, one_smul] at h
  ortho i j hij := by
    show lagIdem x v i * lagIdem x v j = 0
    have h := aeval_mul_lagIdem x v hnod (lagBasis v i) j
    rwa [eval_lagBasis_ne v hij, zero_smul] at h
  complete := by
    simp only [lagIdem, ← map_sum]
    rw [sum_lagBasis v hd, map_one]

theorem mul_lagIdem (x : B) (v : Fin m → S) (hnod : aeval x (Lagrange.nodal Finset.univ v) = 0)
    (i : Fin m) : x * lagIdem x v i = v i • lagIdem x v i := by
  simpa using aeval_mul_lagIdem x v hnod X i

end LagrangeIdem

/-! ### Step E: the duality data from the Casimir spectrum -/

section JimboData

open Polynomial QOU.Nuclear.BlockSimilarityInvariants

variable {S : Type*} [CommRing S] {qS : Sˣ}

/-- The Casimir eigenvalues `cas(n − 2k)`, `k ≤ n/2`. -/
def casPts (qS : Sˣ) (n : ℕ) (k : Fin (n / 2 + 1)) : S := cas qS (n - 2 * (k : ℕ))

/-- **Duality data from the Casimir spectrum.** In any algebra where the JM sum and the Casimir
satisfy the operator identity and the Casimir is killed by `∏_k (C − cas(n − 2k))` with unit
differences of roots, the Lagrange idempotents of `C` are a `TwoRowJimboData`: the JM side is
forced. -/
noncomputable def jimboOfCasimirSpectrum {B : Type*} [Ring B] [Algebra S B] (n : ℕ) (J Cs : B)
    (hop : (qp qS 2 - 1) • J + (1 + qp qS (-2) : S) • (1 : B) = qp qS ((n : ℤ) - 1) • Cs)
    (h2 : IsUnit (qp qS 2 - 1))
    (hd : ∀ i j, i ≠ j → IsUnit (casPts qS n i - casPts qS n j))
    (hnod : aeval Cs (Lagrange.nodal Finset.univ (casPts qS n)) = 0) :
    TwoRowJimboData qS B n where
  e := lagIdem Cs (casPts qS n)
  complete := lagIdem_complete Cs _ hd hnod
  J := J
  C := Cs
  C_eq := by
    have hc := (lagIdem_complete Cs _ hd hnod).complete
    rw [spectralElement]
    calc Cs = Cs * ∑ k, lagIdem Cs (casPts qS n) k := by rw [hc, mul_one]
      _ = _ := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl (fun k _ => ?_)
        rw [mul_lagIdem Cs _ hnod]; rfl
  J_eq := by
    have hc := (lagIdem_complete Cs _ hd hnod).complete
    have hinj : Function.Injective (fun y : B => (qp qS 2 - 1) • y) := by
      intro y y' hyy
      have hyy' : (qp qS 2 - 1) • y = (qp qS 2 - 1) • y' := hyy
      calc y = (Ring.inverse (qp qS 2 - 1) * (qp qS 2 - 1)) • y := by
            rw [Ring.inverse_mul_cancel _ h2, one_smul]
        _ = Ring.inverse (qp qS 2 - 1) • ((qp qS 2 - 1) • y') := by rw [← hyy', smul_smul]
        _ = y' := by rw [smul_smul, Ring.inverse_mul_cancel _ h2, one_smul]
    apply hinj
    simp only
    rw [spectralElement, Finset.smul_sum, eq_sub_of_add_eq hop]
    have hCs : Cs = ∑ k, casPts qS n k • lagIdem Cs (casPts qS n) k := by
      calc Cs = Cs * ∑ k, lagIdem Cs (casPts qS n) k := by rw [hc, mul_one]
        _ = _ := by
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl (fun k _ => mul_lagIdem Cs _ hnod k)
    conv_lhs => rw [hCs, ← hc]
    rw [Finset.smul_sum, Finset.smul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    rw [smul_smul, smul_smul, ← sub_smul]
    congr 1
    have hk : (k : ℕ) ≤ n - k := by have := k.2; omega
    have s := jm_spectral qS hk
    rw [show n - k - k = n - 2 * k by omega,
      show ((n - k : ℕ) : ℤ) + (k : ℕ) - 1 = (n : ℤ) - 1 by
        have := k.2; push_cast [show (k : ℕ) ≤ n by omega]; ring] at s
    rw [casPts]
    linear_combination -s

/-- **The duality data on `V^{⊗n}` for every `n`**, over any commutative ring in which `q² − 1`
and the differences of the Casimir eigenvalues are units (e.g. a field with `q` of infinite order,
by `cas_injective`), from the Casimir minimal polynomial alone: the JM side is proved. -/
noncomputable def jimboTower {S : Type u} [CommRing S] {qS : Sˣ} (n : ℕ)
    (h2 : IsUnit (qp qS 2 - 1))
    (hd : ∀ i j, i ≠ j → IsUnit (casPts qS n i - casPts qS n j))
    (hnod : aeval (tower qS n).ρ.cas (Lagrange.nodal Finset.univ (casPts qS n)) = 0) :
    TwoRowJimboData qS (tower qS n).A n :=
  jimboOfCasimirSpectrum n (jmJ qS n) _ (jm_casimir_every_n n) h2 hd hnod

end JimboData

end QOU.Nuclear.JimboEveryN