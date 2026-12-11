/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.JimboEveryN

/-!
# The Casimir minimal polynomial on `V^{⊗n}`

Any commutative ring `R`, `q : Rˣ` generic (`q^a − 1` a unit for `a ≠ 0`). No `sorry`, no `ℝ`.

This removes the last input of `jimboTower` (PR #11729):

* `tensorV_cas_quadratic`: on `M ⊗ V`, `C'² − [2]cC' + c² + (q − q⁻¹)² = 0` with `c = C ⊗ 1`
  (needs the commutator relation `EFrel` and the centrality of `C`, both proved here).
* `cas_two_eq_zero`: with `E`, `F` nilpotent and the weights of `V^{⊗N}`, nothing has Casimir
  `2 = cas(−1)`; a top-down weight argument and the Cartan involution `swap`. This kills the
  spurious root that the quadratic relation produces at the `cas(0)` block.
* `tower_cas_nodal`: `∏_{k ≤ n/2} (C − cas(n − 2k)) = 0` on `V^{⊗n}` for every `n`.
* `jimboTowerGeneric`: `TwoRowJimboData` on `V^{⊗n}` for every `n`, unconditionally.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.JimboEveryN

open Matrix QOU.Nuclear.TwoRowSpinDuality

variable {R : Type u} [CommRing R] {q : Rˣ}
variable {A : Type*} [Ring A] [Algebra R A]

theorem UqRep.E_Ki (ρ : UqRep q A) : ρ.E * ρ.Ki = qp q 2 • (ρ.Ki * ρ.E) := by
  calc ρ.E * ρ.Ki = ρ.Ki * ρ.K * ρ.E * ρ.Ki := by rw [ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.K * ρ.E) * ρ.Ki := by simp only [mul_assoc]
    _ = ρ.Ki * (qp q 2 • (ρ.E * ρ.K)) * ρ.Ki := by rw [ρ.K_E]
    _ = qp q 2 • (ρ.Ki * ρ.E * (ρ.K * ρ.Ki)) := by
      simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = qp q 2 • (ρ.Ki * ρ.E) := by rw [ρ.K_Ki, mul_one]

theorem UqRep.F_Ki (ρ : UqRep q A) : ρ.F * ρ.Ki = qp q (-2) • (ρ.Ki * ρ.F) := by
  calc ρ.F * ρ.Ki = ρ.Ki * ρ.K * ρ.F * ρ.Ki := by rw [ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.K * ρ.F) * ρ.Ki := by simp only [mul_assoc]
    _ = ρ.Ki * (qp q (-2) • (ρ.F * ρ.K)) * ρ.Ki := by rw [ρ.K_F]
    _ = qp q (-2) • (ρ.Ki * ρ.F * (ρ.K * ρ.Ki)) := by
      simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    _ = qp q (-2) • (ρ.Ki * ρ.F) := by rw [ρ.K_Ki, mul_one]

/-- The commutator relation `(q − q⁻¹)(EF − FE) = K − K⁻¹`. -/
def UqRep.EFrel (ρ : UqRep q A) : Prop :=
  hq q • (ρ.E * ρ.F - ρ.F * ρ.E) = ρ.K - ρ.Ki

theorem trivialRep_EFrel : (trivialRep (q := q)).EFrel := by
  simp [UqRep.EFrel, trivialRep]

theorem tensorV_EFrel (ρ : UqRep q A) (h : ρ.EFrel) : ρ.tensorV.EFrel := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at h ⊢
  simp only [hq] at h
  rw [smul_sub] at h
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [UqRep.tensorV, hq, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub, sub_smul,
      smul_add, mul_smul_comm, smul_mul_assoc, ρ.E_Ki, ρ.F_Ki, qp_two_eq, qp_neg_two_eq]
  all_goals first
    | (match_scalars <;> grind)
    | (linear_combination (norm := skip) qp q 1 • h; match_scalars <;> grind)
    | (linear_combination (norm := skip) qp q (-1) • h; match_scalars <;> grind)

/-! ### The Casimir is central -/

theorem UqRep.K_E' (ρ : UqRep q A) (x : A) : ρ.K * (ρ.E * x) = qp q 2 • (ρ.E * (ρ.K * x)) := by
  rw [← mul_assoc, ρ.K_E, smul_mul_assoc, mul_assoc]

theorem UqRep.K_F' (ρ : UqRep q A) (x : A) :
    ρ.K * (ρ.F * x) = qp q (-2) • (ρ.F * (ρ.K * x)) := by
  rw [← mul_assoc, ρ.K_F, smul_mul_assoc, mul_assoc]

theorem UqRep.E_Ki' (ρ : UqRep q A) (x : A) :
    ρ.E * (ρ.Ki * x) = qp q 2 • (ρ.Ki * (ρ.E * x)) := by
  rw [← mul_assoc, ρ.E_Ki, smul_mul_assoc, mul_assoc]

theorem UqRep.F_Ki' (ρ : UqRep q A) (x : A) :
    ρ.F * (ρ.Ki * x) = qp q (-2) • (ρ.Ki * (ρ.F * x)) := by
  rw [← mul_assoc, ρ.F_Ki, smul_mul_assoc, mul_assoc]

theorem UqRep.Ki_K' (ρ : UqRep q A) (x : A) : ρ.Ki * (ρ.K * x) = x := by
  rw [← mul_assoc, ρ.Ki_K, one_mul]

theorem UqRep.K_Ki' (ρ : UqRep q A) (x : A) : ρ.K * (ρ.Ki * x) = x := by
  rw [← mul_assoc, ρ.K_Ki, one_mul]

theorem UqRep.cas_K (ρ : UqRep q A) : ρ.cas * ρ.K = ρ.K * ρ.cas := by
  have hxy := qp_one_mul_neg q
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.K_F',
    ρ.K_E, ρ.K_Ki, ρ.Ki_K, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_E (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.cas * ρ.E = ρ.E * ρ.cas := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at hEF
  have r := congrArg (· * ρ.E) hEF
  simp only [smul_mul_assoc, sub_mul, mul_assoc, smul_sub] at r
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.E_Ki,
    smul_smul] at r ⊢
  rw [ρ.K_E] at r ⊢
  simp only [hq] at r ⊢
  linear_combination (norm := skip) (-(qp q 1 - qp q (-1))) • r
  simp only [smul_sub, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_F (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.cas * ρ.F = ρ.F * ρ.cas := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at hEF
  have r := congrArg (ρ.F * ·) hEF
  simp only [mul_smul_comm, mul_sub, mul_assoc, smul_sub] at r
  simp only [UqRep.cas, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_assoc, ρ.F_Ki,
    smul_smul] at r ⊢
  rw [ρ.K_F]
  simp only [hq] at r ⊢
  linear_combination (norm := skip) (qp q 1 - qp q (-1)) • r
  simp only [smul_sub, smul_smul, qp_two_eq, qp_neg_two_eq]
  match_scalars <;> grind

theorem UqRep.cas_Ki (ρ : UqRep q A) : ρ.cas * ρ.Ki = ρ.Ki * ρ.cas := by
  calc ρ.cas * ρ.Ki = ρ.Ki * (ρ.K * ρ.cas) * ρ.Ki := by rw [← mul_assoc, ρ.Ki_K, one_mul]
    _ = ρ.Ki * (ρ.cas * ρ.K) * ρ.Ki := by rw [ρ.cas_K]
    _ = ρ.Ki * ρ.cas := by rw [mul_assoc, mul_assoc, ρ.K_Ki, mul_one]

/-! ### The Casimir of `M ⊗ V` in terms of the Casimir of `M` -/

/-- `Δ(C)` on `M ⊗ V`, written with `C_M` as an atom. -/
theorem tensorV_cas_eq (ρ : UqRep q A) :
    ρ.tensorV.cas = !![qp q 1 • ρ.cas - (hq q * qp q (-1)) • ρ.Ki, hq q ^ 2 • ρ.F;
      ((qp q 2 - 1) * hq q) • (ρ.Ki * ρ.E), (qp q 2 - 1) • ρ.Ki + qp q (-1) • ρ.cas] := by
  have hxy := qp_one_mul_neg q
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [UqRep.tensorV, UqRep.cas, hq, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub,
      smul_add, mul_smul_comm, smul_mul_assoc, qp_two_eq]
  all_goals (match_scalars <;> grind)

theorem UqRep.Ki_cas' (ρ : UqRep q A) (x : A) : ρ.Ki * (ρ.cas * x) = ρ.cas * (ρ.Ki * x) := by
  rw [← mul_assoc, ← ρ.cas_Ki, mul_assoc]

theorem UqRep.F_cas' (ρ : UqRep q A) (hEF : ρ.EFrel) (x : A) :
    ρ.F * (ρ.cas * x) = ρ.cas * (ρ.F * x) := by
  rw [← mul_assoc, ← ρ.cas_F hEF, mul_assoc]

theorem UqRep.E_cas' (ρ : UqRep q A) (hEF : ρ.EFrel) (x : A) :
    ρ.E * (ρ.cas * x) = ρ.cas * (ρ.E * x) := by
  rw [← mul_assoc, ← ρ.cas_E hEF, mul_assoc]

/-- **The quadratic relation on `M ⊗ V`.** With `C' = Δ(C)` and `c = C ⊗ 1`,
`C'² − [2] c C' + c² + (q − q⁻¹)² = 0`. On a block where `c = cas(m)` its roots are
`cas(m + 1)` and `cas(m − 1)`. -/
theorem tensorV_cas_quadratic (ρ : UqRep q A) (hEF : ρ.EFrel) :
    ρ.tensorV.cas * ρ.tensorV.cas - (qp q 1 + qp q (-1)) • (diag2 ρ.cas * ρ.tensorV.cas)
      + diag2 (ρ.cas * ρ.cas) + hq q ^ 2 • (1 : Matrix (Fin 2) (Fin 2) A) = 0 := by
  have hxy := qp_one_mul_neg q
  have rFE : hq q ^ 2 • (ρ.Ki * (ρ.F * ρ.E)) =
      ρ.cas * ρ.Ki - qp q 1 • (1 : A) - qp q (-1) • (ρ.Ki * ρ.Ki) := by
    have e : ρ.Ki * ρ.cas = hq q ^ 2 • (ρ.Ki * (ρ.F * ρ.E)) + qp q 1 • (1 : A)
        + qp q (-1) • (ρ.Ki * ρ.Ki) := by
      simp only [UqRep.cas, mul_add, mul_smul_comm, ρ.Ki_K]
    rw [← ρ.cas_Ki] at e
    rw [e]; abel
  have rEF := congrArg (ρ.Ki * ·) hEF
  simp only [hq, mul_smul_comm, mul_sub, ← mul_assoc, ρ.Ki_K] at rEF
  simp only [mul_assoc] at rEF
  rw [tensorV_cas_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [diag2, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_sub, sub_smul,
      smul_add, add_smul, mul_smul_comm, smul_mul_assoc, mul_add, add_mul, mul_sub, sub_mul,
      mul_assoc, ρ.Ki_cas', ρ.F_cas' hEF, ρ.E_cas' hEF, ← ρ.cas_F hEF, ← ρ.cas_E hEF,
      ← ρ.cas_Ki, ρ.F_Ki', ρ.E_Ki', ρ.F_Ki, ρ.E_Ki, ρ.Ki_K', ρ.Ki_K, qp_two_eq, qp_neg_two_eq, hq]
  all_goals simp only [hq, qp_neg_two_eq] at rFE
  all_goals first
    | (match_scalars <;> grind)
    | (linear_combination (norm := skip)
        ((qp q 1 - qp q (-1)) * (1 - qp q (-1) ^ 2)) • rFE
       match_scalars <;> grind)
    | (linear_combination (norm := skip)
        ((qp q 1 ^ 2 - 1) * (qp q 1 - qp q (-1)) ^ 2) • rEF +
          ((qp q 1 ^ 2 - 1) * (qp q 1 - qp q (-1))) • rFE
       match_scalars <;> grind)

/-! ### Polynomial lemmas -/

section PolyLemmas

open Polynomial

variable {S : Type*} [CommRing S] {B : Type*} [Ring B] [Algebra S B]

/-- A polynomial in `x` acts on an `x`-eigenvector by its value. -/
theorem aeval_mul_eigen (x v : B) (a : S) (hv : x * v = a • v) (p : S[X]) :
    aeval x p * v = eval a p • v := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, add_mul, hp, hr, eval_add, add_smul]
  | monomial k c =>
    have hk : x ^ k * v = a ^ k • v := by
      induction k with
      | zero => simp
      | succ k ih => rw [pow_succ, mul_assoc, hv, mul_smul_comm, ih, smul_smul, pow_succ, mul_comm]
    rw [aeval_monomial, eval_monomial, mul_assoc, hk, Algebra.smul_def, ← mul_assoc,
      ← map_mul, ← Algebra.smul_def]

/-- **Two-root vanishing.** If `(x − a)(x − b)` kills `w` and `a − b` is a unit, every polynomial
vanishing at `a` and `b` kills `w`. -/
theorem aeval_mul_eq_zero_of_two_roots (x w : B) (a b : S) (hab : IsUnit (a - b))
    (hw : aeval x ((X - C a) * (X - C b)) * w = 0) (P : S[X]) (ha : P.eval a = 0)
    (hb : P.eval b = 0) : aeval x P * w = 0 := by
  have hmon : ((X - C a) * (X - C b)).Monic := (monic_X_sub_C a).mul (monic_X_sub_C b)
  have hdiv := modByMonic_add_div P ((X - C a) * (X - C b))
  have hrem : P %ₘ ((X - C a) * (X - C b)) = 0 := by
    cases subsingleton_or_nontrivial S with
    | inl _ => exact Subsingleton.elim _ _
    | inr _ =>
    refine eq_zero_of_eval_nodes 2 ![a, b] (fun i j hij => ?_) _ ?_ (fun i => ?_)
    · fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · exact hab
      · show IsUnit (b - a); rw [← neg_sub]; exact hab.neg
      · exact absurd rfl hij
    · have hQdeg : ((X - C a) * (X - C b)).natDegree = 2 := by
        rw [(monic_X_sub_C a).natDegree_mul (monic_X_sub_C b), natDegree_X_sub_C, natDegree_X_sub_C]
      have hQ1 : (X - C a) * (X - C b) ≠ 1 := fun h => by
        rw [h, natDegree_one] at hQdeg; exact absurd hQdeg (by norm_num)
      exact hQdeg ▸ natDegree_modByMonic_lt P hmon hQ1
    · have e := congrArg (eval (![a, b] i)) hdiv
      fin_cases i
      · simp only [eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, add_zero] at e
        simpa [ha] using e
      · simp only [eval_add, eval_mul, eval_sub, eval_X, eval_C, sub_self, mul_zero, zero_mul,
          add_zero] at e
        simpa [hb] using e
  rw [← hdiv, hrem, zero_add, mul_comm, map_mul, mul_assoc, hw, mul_zero]

theorem aeval_mul_comm (x y : B) (h : x * y = y * x) (p : S[X]) :
    aeval x p * y = y * aeval x p := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, add_mul, mul_add, hp, hr]
  | monomial k c =>
    rw [aeval_monomial, mul_assoc, (Commute.pow_left h k).eq, ← mul_assoc, Algebra.commutes,
      mul_assoc]

end PolyLemmas

/-! ### The Cartan involution and the weight argument -/

/-- The Cartan involution `E ↔ F`, `K ↔ K⁻¹`. -/
def UqRep.swap (ρ : UqRep q A) : UqRep q A where
  E := ρ.F
  F := ρ.E
  K := ρ.Ki
  Ki := ρ.K
  K_Ki := ρ.Ki_K
  Ki_K := ρ.K_Ki
  K_E := by
    have hxy := qp_one_mul_neg q
    rw [ρ.F_Ki, smul_smul, qp_two_eq, qp_neg_two_eq,
      show qp q 1 ^ 2 * qp q (-1) ^ 2 = (1 : R) by rw [← mul_pow, hxy, one_pow], one_smul]
  K_F := by
    have hxy := qp_one_mul_neg q
    rw [ρ.E_Ki, smul_smul, qp_two_eq, qp_neg_two_eq,
      show qp q (-1) ^ 2 * qp q 1 ^ 2 = (1 : R) by rw [← mul_pow, mul_comm, hxy, one_pow], one_smul]

theorem UqRep.swap_cas (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.swap.cas = ρ.cas := by
  have hxy := qp_one_mul_neg q
  unfold UqRep.EFrel at hEF
  simp only [hq, smul_sub] at hEF
  simp only [UqRep.cas, UqRep.swap, hq]
  linear_combination (norm := skip) (qp q 1 - qp q (-1)) • hEF
  simp only [smul_sub, smul_smul]
  match_scalars <;> grind

theorem UqRep.Ki_of_K (ρ : UqRep q A) {v : A} {j : ℤ} (hv : ρ.K * v = qp q j • v) :
    ρ.Ki * v = qp q (-j) • v := by
  calc ρ.Ki * v = qp q (-j) • (qp q j • (ρ.Ki * v)) := by
        rw [smul_smul, ← qp_add, neg_add_cancel, qp_zero, one_smul]
    _ = qp q (-j) • v := by rw [← mul_smul_comm, ← hv, ← mul_assoc, ρ.Ki_K, one_mul]

/-- **Top-down weight argument.** If `E^k v = 0`, `v` has weight `q^j`, `C v = c v`, and
`c − q^{j'+1} − q^{−(j'+1)}` is a unit for every `j' ≥ j`, then `v = 0`. -/
theorem UqRep.kill_top (ρ : UqRep q A) (hEF : ρ.EFrel) (c : R) :
    ∀ (k : ℕ) (v : A) (j : ℤ),
      (∀ j' : ℤ, j ≤ j' → IsUnit (c - qp q (j' + 1) - qp q (-(j' + 1)))) →
      ρ.E ^ k * v = 0 → ρ.K * v = qp q j • v → ρ.cas * v = c • v → v = 0
  | 0, v, _, _, hk, _, _ => by rwa [pow_zero, one_mul] at hk
  | k + 1, v, j, hu, hk, hK, hC => by
    have hw : ρ.E * v = 0 := by
      refine ρ.kill_top hEF c k (ρ.E * v) (j + 2) (fun j' hj' => hu j' (by omega)) ?_ ?_ ?_
      · rw [← mul_assoc, ← pow_succ, hk]
      · rw [← mul_assoc, ρ.K_E, smul_mul_assoc, mul_assoc, hK, mul_smul_comm, smul_smul, ← qp_add,
          add_comm]
      · rw [← mul_assoc, ρ.cas_E hEF, mul_assoc, hC, mul_smul_comm]
    have hKi := ρ.Ki_of_K hK
    have e : ρ.cas * v = (qp q (j + 1) + qp q (-(j + 1))) • v := by
      rw [UqRep.cas, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, mul_assoc,
        hw, mul_zero, smul_zero, zero_add, hK, hKi, smul_smul, smul_smul, ← qp_add, ← qp_add,
        add_smul]
      congr 2 <;> ring_nf
    have h0 : (c - qp q (j + 1) - qp q (-(j + 1))) • v = 0 := by
      rw [sub_smul, sub_smul, ← hC, sub_sub, ← add_smul, ← e, sub_self]
    exact ((hu j le_rfl).smul_eq_zero).mp h0

theorem UqRep.swap_EFrel (ρ : UqRep q A) (hEF : ρ.EFrel) : ρ.swap.EFrel := by
  unfold UqRep.EFrel at hEF ⊢
  simp only [UqRep.swap]
  rw [← neg_sub, smul_neg, hEF, neg_sub]

/-- `q` is *generic*: `q^a − 1` is a unit for every `a ≠ 0` (e.g. a field with `q` of infinite
order). -/
def Generic (q : Rˣ) : Prop := ∀ a : ℤ, a ≠ 0 → IsUnit (qp q a - 1)

theorem qp_isUnit (q : Rˣ) (a : ℤ) : IsUnit (qp q a) := by
  unfold qp; exact Units.isUnit _

theorem two_sub_isUnit (hg : Generic q) {a : ℤ} (ha : a ≠ 0) :
    IsUnit ((2 : R) - qp q a - qp q (-a)) := by
  have hxy : qp q a * qp q (-a) = (1 : R) := by rw [← qp_add, add_neg_cancel, qp_zero]
  have e : (2 : R) - qp q a - qp q (-a) = -(qp q (-a) * (qp q a - 1) ^ 2) := by
    linear_combination (qp q a - 1) * hxy - 2 * hxy + hxy
  rw [e]
  exact ((qp_isUnit q (-a)).mul ((hg a ha).pow 2)).neg

/-- The weights `q^{N − 2i}` of `V^{⊗N}`. -/
def wPts (q : Rˣ) (N : ℕ) (i : Fin (N + 1)) : R := qp q ((N : ℤ) - 2 * (i : ℕ))

theorem wPts_sub_isUnit (hg : Generic q) (N : ℕ) (i j : Fin (N + 1)) (hij : i ≠ j) :
    IsUnit (wPts q N i - wPts q N j) := by
  have e : wPts q N i - wPts q N j =
      qp q ((N : ℤ) - 2 * (j : ℕ)) * (qp q (2 * ((j : ℕ) : ℤ) - 2 * (i : ℕ)) - 1) := by
    rw [wPts, wPts, mul_sub, ← qp_add, mul_one]; congr 2; ring
  rw [e]
  refine (qp_isUnit q _).mul (hg _ ?_)
  intro h; apply hij; ext; omega

/-- **No Casimir value 2.** On a module where `E` and `F` are nilpotent and `K` has the weights of
`V^{⊗N}`, nothing has Casimir `2 = cas(−1)`: this kills the spurious root of the quadratic
relation at the `cas(0)` block. -/
theorem UqRep.cas_two_eq_zero (ρ : UqRep q A) (hEF : ρ.EFrel) (hg : Generic q) (N k : ℕ)
    (hE : ρ.E ^ k = 0) (hF : ρ.F ^ k = 0)
    (hK : Polynomial.aeval ρ.K (Lagrange.nodal Finset.univ (wPts q N)) = 0)
    (e : A) (he : ρ.cas * e = (2 : R) • e) : e = 0 := by
  have hc := (lagIdem_complete ρ.K (wPts q N) (wPts_sub_isUnit hg N) hK).complete
  rw [← one_mul e, ← hc, Finset.sum_mul]
  refine Finset.sum_eq_zero (fun i _ => ?_)
  set v := lagIdem ρ.K (wPts q N) i * e
  have hKv : ρ.K * v = qp q ((N : ℤ) - 2 * (i : ℕ)) • v := by
    rw [← mul_assoc, mul_lagIdem _ _ hK, smul_mul_assoc]; rfl
  have hCv : ρ.cas * v = (2 : R) • v := by
    rw [← mul_assoc, lagIdem, ← aeval_mul_comm ρ.K ρ.cas ρ.cas_K.symm, mul_assoc, he,
      mul_smul_comm]; rfl
  by_cases hj : (0 : ℤ) ≤ (N : ℤ) - 2 * (i : ℕ)
  · refine ρ.kill_top hEF 2 k v _ (fun j' hj' => ?_) (by rw [hE, zero_mul]) hKv hCv
    have := two_sub_isUnit hg (a := j' + 1) (by omega)
    exact this
  · have hKi := ρ.Ki_of_K hKv
    refine ρ.swap.kill_top (ρ.swap_EFrel hEF) 2 k v _ (fun j' hj' => ?_)
      (by show ρ.F ^ k * v = 0; rw [hF, zero_mul]) hKi ?_
    · exact two_sub_isUnit hg (a := j' + 1) (by omega)
    · rw [ρ.swap_cas hEF]; exact hCv

/-! ### Facts on the tower `V^{⊗n}` -/

theorem tower_EFrel (n : ℕ) : (tower q n).ρ.EFrel := by
  induction n with
  | zero => exact trivialRep_EFrel
  | succ n ih => exact tensorV_EFrel _ ih

/-- `E` on `M ⊗ V` is upper triangular: `E'^k = [[q^k E^k, c E^{k−1}], [0, q^{−k} E^k]]`. -/
theorem tensorV_E_pow (ρ : UqRep q A) (k : ℕ) : ∃ c : R, ρ.tensorV.E ^ (k + 1) =
    !![qp q (k + 1) • ρ.E ^ (k + 1), c • ρ.E ^ k; 0, qp q (-(k + 1 : ℤ)) • ρ.E ^ (k + 1)] := by
  have hxy := qp_one_mul_neg q
  induction k with
  | zero =>
    refine ⟨1, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [UqRep.tensorV]
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨qp q (k + 1) + c * qp q (-1), ?_⟩
    rw [pow_succ, hc]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [UqRep.tensorV, Matrix.mul_apply, Fin.sum_univ_two, smul_smul, smul_mul_assoc,
        mul_smul_comm, ← pow_succ, add_smul]
    all_goals first
      | (congr 1; rw [← qp_add]; congr 1; push_cast; ring)
      | (rw [mul_comm]; congr 1; rw [← qp_add]; congr 1; push_cast; ring)
      | (congr 1; ring)

theorem tensorV_E_nil (ρ : UqRep q A) {k : ℕ} (h : ρ.E ^ k = 0) : ρ.tensorV.E ^ (k + 1) = 0 := by
  obtain ⟨c, hc⟩ := tensorV_E_pow ρ k
  rw [hc, pow_succ, h, zero_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem UqRep.F_pow_Ki (ρ : UqRep q A) (k : ℕ) :
    ρ.F ^ k * ρ.Ki = qp q (-2 * (k : ℤ)) • (ρ.Ki * ρ.F ^ k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, mul_assoc, ρ.F_Ki, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc, smul_smul,
      mul_assoc, ← pow_succ, ← qp_add]
    congr 2; push_cast; ring

/-- `F` on `M ⊗ V` is lower triangular: `F'^k = [[F^k, 0], [c K⁻¹ F^{k−1}, F^k]]`. -/
theorem tensorV_F_pow (ρ : UqRep q A) (k : ℕ) : ∃ c : R, ρ.tensorV.F ^ (k + 1) =
    !![ρ.F ^ (k + 1), 0; c • (ρ.Ki * ρ.F ^ k), ρ.F ^ (k + 1)] := by
  induction k with
  | zero =>
    refine ⟨1, ?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> simp [UqRep.tensorV]
  | succ k ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨c + qp q (-2 * ((k + 1 : ℕ) : ℤ)), ?_⟩
    rw [pow_succ, hc]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [UqRep.tensorV, Matrix.mul_apply, Fin.sum_univ_two, ← pow_succ, add_smul,
        smul_mul_assoc, mul_assoc, ρ.F_pow_Ki]

theorem tensorV_F_nil (ρ : UqRep q A) {k : ℕ} (h : ρ.F ^ k = 0) : ρ.tensorV.F ^ (k + 1) = 0 := by
  obtain ⟨c, hc⟩ := tensorV_F_pow ρ k
  rw [hc, pow_succ, h, zero_mul, mul_zero, smul_zero]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem tower_E_nil (n : ℕ) : (tower q n).ρ.E ^ (n + 1) = 0 := by
  induction n with
  | zero => exact (pow_one _).trans rfl
  | succ n ih => exact tensorV_E_nil _ ih

theorem tower_F_nil (n : ℕ) : (tower q n).ρ.F ^ (n + 1) = 0 := by
  induction n with
  | zero => exact (pow_one _).trans rfl
  | succ n ih => exact tensorV_F_nil _ ih

section KWeights

open Polynomial

theorem blockdiag_pow (a b : A) (k : ℕ) :
    (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) A) ^ k = !![a ^ k, 0; 0, b ^ k] := by
  induction k with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
  | succ k ih =>
    rw [pow_succ, ih]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, pow_succ]

theorem aeval_blockdiag (a b : A) (p : R[X]) :
    aeval (!![a, 0; 0, b] : Matrix (Fin 2) (Fin 2) A) p = !![aeval a p, 0; 0, aeval b p] := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr =>
    rw [map_add, hp, hr, map_add, map_add]
    ext i j; fin_cases i <;> fin_cases j <;> simp
  | monomial k c =>
    rw [aeval_monomial, aeval_monomial, aeval_monomial, blockdiag_pow,
      Matrix.algebraMap_eq_diagonal]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply]

theorem aeval_smul_eq_comp (c : R) (x : A) (p : R[X]) :
    aeval (c • x) p = aeval x (p.comp (C c * X)) := by
  rw [aeval_comp, map_mul, aeval_C, aeval_X, ← Algebra.smul_def]

theorem X_sub_comp_scale (c a : R) :
    (X - C (c * a)).comp (C c * X) = C c * (X - C a) := by
  simp [sub_comp, mul_sub, C_mul]

theorem nodal_wPts_comp_up (n : ℕ) :
    Lagrange.nodal Finset.univ (wPts q n) ∣
      (Lagrange.nodal Finset.univ (wPts q (n + 1))).comp (C (qp q 1) * X) := by
  unfold Lagrange.nodal
  rw [prod_comp]
  conv_rhs => rw [Fin.prod_univ_castSucc]
  apply dvd_mul_of_dvd_left
  have e : ∀ i : Fin (n + 1), (X - C (wPts q (n + 1) i.castSucc)).comp (C (qp q 1) * X) =
      C (qp q 1) * (X - C (wPts q n i)) := fun i => by
    rw [← X_sub_comp_scale]; congr 3
    rw [wPts, wPts, ← qp_add]; congr 1; simp; ring
  simp only [e, Finset.prod_mul_distrib]
  exact Dvd.intro_left _ rfl

theorem nodal_wPts_comp_down (n : ℕ) :
    Lagrange.nodal Finset.univ (wPts q n) ∣
      (Lagrange.nodal Finset.univ (wPts q (n + 1))).comp (C (qp q (-1)) * X) := by
  unfold Lagrange.nodal
  rw [prod_comp]
  conv_rhs => rw [Fin.prod_univ_succ]
  apply dvd_mul_of_dvd_right
  have e : ∀ i : Fin (n + 1), (X - C (wPts q (n + 1) i.succ)).comp (C (qp q (-1)) * X) =
      C (qp q (-1)) * (X - C (wPts q n i)) := fun i => by
    rw [← X_sub_comp_scale]; congr 3
    rw [wPts, wPts, ← qp_add]; congr 1; simp; ring
  simp only [e, Finset.prod_mul_distrib]
  exact Dvd.intro_left _ rfl

set_option backward.isDefEq.respectTransparency false in
theorem tower_K_nodal (n : ℕ) :
    aeval (tower q n).ρ.K (Lagrange.nodal Finset.univ (wPts q n)) = 0 := by
  induction n with
  | zero =>
    show aeval (1 : R) (Lagrange.nodal Finset.univ (wPts q 0)) = 0
    rw [Lagrange.nodal, Fin.prod_univ_one]
    simp [wPts]
  | succ n ih =>
    show aeval (!![qp q 1 • (tower q n).ρ.K, 0; 0, qp q (-1) • (tower q n).ρ.K]) _ = 0
    rw [aeval_blockdiag, aeval_smul_eq_comp, aeval_smul_eq_comp]
    obtain ⟨r1, h1⟩ := nodal_wPts_comp_up (q := q) n
    obtain ⟨r2, h2⟩ := nodal_wPts_comp_down (q := q) n
    rw [h1, h2, map_mul, map_mul, ih, zero_mul, zero_mul]
    ext i j; fin_cases i <;> fin_cases j <;> simp

end KWeights

/-! ### Casimir values -/

/-- `cas(m) = q^{m+1} + q^{−(m+1)}` for integer `m`; `cas(−1) = 2`. -/
def casZ (q : Rˣ) (m : ℤ) : R := qp q (m + 1) + qp q (-(m + 1))

theorem casZ_neg_one : casZ q (-1) = (2 : R) := by
  simp [casZ]; norm_num

theorem casZ_sub_isUnit (hg : Generic q) {a b : ℤ} (h1 : a ≠ b) (h2 : a + b + 2 ≠ 0) :
    IsUnit (casZ q a - casZ q b) := by
  have e1 : qp q (b + 1) * qp q (a - b) = qp q (a + 1) := by rw [← qp_add]; congr 1; ring
  have e2 : qp q (b + 1) * qp q (-(a + b + 2)) = qp q (-(a + 1)) := by
    rw [← qp_add]; congr 1; ring
  have e3 : qp q (b + 1) * qp q (a - b) * qp q (-(a + b + 2)) = qp q (-(b + 1)) := by
    rw [← qp_add, ← qp_add]; congr 1; ring
  have e : casZ q a - casZ q b =
      qp q (b + 1) * (qp q (a - b) - 1) * (-(qp q (-(a + b + 2)) - 1)) := by
    rw [casZ, casZ]; linear_combination -e1 - e2 + e3
  rw [e]
  exact ((qp_isUnit q _).mul (hg _ (sub_ne_zero.mpr h1))).mul
    (hg _ (by intro h; apply h2; linarith)).neg

theorem casPts_eq (n : ℕ) (k : Fin (n / 2 + 1)) :
    casPts q n k = casZ q ((n : ℤ) - 2 * (k : ℕ)) := by
  have hk := k.2
  rw [casPts, cas, casZ]
  have : ((n - 2 * (k : ℕ) : ℕ) : ℤ) = (n : ℤ) - 2 * (k : ℕ) := by
    have : 2 * (k : ℕ) ≤ n := by omega
    push_cast [this]; ring
  rw [this]

theorem casPts_sub_isUnit (hg : Generic q) (n : ℕ) (i j : Fin (n / 2 + 1)) (hij : i ≠ j) :
    IsUnit (casPts q n i - casPts q n j) := by
  rw [casPts_eq, casPts_eq]
  have hi := i.2; have hj := j.2
  refine casZ_sub_isUnit hg ?_ ?_
  · intro h; apply hij; ext; omega
  · omega

/-! ### Removing the spurious root -/

section Kill

open Polynomial

/-- **Removing the root `2`.** If `(C − 2)·∏(C − v_i)` kills the Casimir, the `v_i` and `2` have unit
differences, and nothing has Casimir `2`, then `∏(C − v_i)` already kills it. -/
theorem nodal_of_nodal_mul_two (ρ : UqRep q A) (hEF : ρ.EFrel) (hg : Generic q) (N k : ℕ)
    (hE : ρ.E ^ k = 0) (hF : ρ.F ^ k = 0)
    (hK : aeval ρ.K (Lagrange.nodal Finset.univ (wPts q N)) = 0) {m : ℕ} (v : Fin m → R)
    (hd : ∀ i j, i ≠ j → IsUnit (v i - v j)) (h2 : ∀ i, IsUnit ((2 : R) - v i))
    (hP : aeval ρ.cas ((X - C 2) * Lagrange.nodal Finset.univ v) = 0) :
    aeval ρ.cas (Lagrange.nodal Finset.univ v) = 0 := by
  set v' : Fin (m + 1) → R := Fin.cons 2 v
  have hnod' : Lagrange.nodal Finset.univ v' = (X - C 2) * Lagrange.nodal Finset.univ v := by
    unfold Lagrange.nodal; rw [Fin.prod_univ_succ]; rfl
  have hd' : ∀ i j, i ≠ j → IsUnit (v' i - v' j) := by
    intro i j hij
    cases i using Fin.cases with
    | zero =>
      cases j using Fin.cases with
      | zero => exact absurd rfl hij
      | succ j => exact h2 j
    | succ i =>
      cases j using Fin.cases with
      | zero => show IsUnit (v i - 2); rw [← neg_sub]; exact (h2 i).neg
      | succ j => exact hd i j (fun h => hij (by rw [h]))
  rw [← hnod'] at hP
  have hc := (lagIdem_complete ρ.cas v' hd' hP).complete
  rw [← mul_one (aeval ρ.cas _), ← hc, Finset.mul_sum, Fin.sum_univ_succ,
    aeval_mul_lagIdem _ _ hP, Finset.sum_eq_zero (fun i _ => by
      rw [aeval_mul_lagIdem _ _ hP]
      show eval (v i) _ • _ = 0
      rw [Lagrange.eval_nodal_at_node (Finset.mem_univ i), zero_smul])]
  have h0 : lagIdem ρ.cas v' 0 = 0 :=
    ρ.cas_two_eq_zero hEF hg N k hE hF hK _ (mul_lagIdem ρ.cas v' hP 0)
  rw [h0, smul_zero, add_zero]

end Kill

/-! ### The induction step -/

section Step

open Polynomial

theorem diag2_sum {ι : Type*} (s : Finset ι) (f : ι → A) :
    diag2 (∑ i ∈ s, f i) = ∑ i ∈ s, diag2 (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => ext i j; fin_cases i <;> fin_cases j <;> simp [diag2]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, diag2_add, ih]

theorem diag2_mul (a b : A) : diag2 a * diag2 b = diag2 (a * b) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [diag2, Matrix.mul_apply]

theorem UqRep.cas_Ki' (ρ : UqRep q A) (x : A) : ρ.cas * (ρ.Ki * x) = ρ.Ki * (ρ.cas * x) := by
  rw [← mul_assoc, ρ.cas_Ki, mul_assoc]

theorem diag2_cas_comm (ρ : UqRep q A) (hEF : ρ.EFrel) :
    diag2 ρ.cas * ρ.tensorV.cas = ρ.tensorV.cas * diag2 ρ.cas := by
  rw [tensorV_cas_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [diag2, Matrix.mul_apply, mul_sub, sub_mul, mul_add, add_mul, mul_smul_comm,
      smul_mul_assoc, ρ.cas_Ki, ρ.cas_Ki', ρ.cas_F hEF, mul_assoc, ρ.cas_E hEF]

/-- On a block of `M` where `C = cas(m)`, the Casimir of `M ⊗ V` satisfies
`(C' − cas(m+1))(C' − cas(m−1)) = 0`. -/
theorem tensorV_cas_block (ρ : UqRep q A) (hEF : ρ.EFrel) (m : ℤ) (e : A)
    (he : ρ.cas * e = casZ q m • e) :
    aeval ρ.tensorV.cas ((X - C (casZ q (m + 1))) * (X - C (casZ q (m - 1)))) * diag2 e = 0 := by
  have hxy := qp_one_mul_neg q
  have hDw : diag2 ρ.cas * diag2 e = casZ q m • diag2 e := by rw [diag2_mul, he, diag2_smul]
  have hDYw : diag2 ρ.cas * (ρ.tensorV.cas * diag2 e) = casZ q m • (ρ.tensorV.cas * diag2 e) := by
    rw [← mul_assoc, diag2_cas_comm ρ hEF, mul_assoc, hDw, mul_smul_comm]
  have hDDw : diag2 (ρ.cas * ρ.cas) * diag2 e = (casZ q m * casZ q m) • diag2 e := by
    rw [← diag2_mul, mul_assoc, hDw, mul_smul_comm, hDw, smul_smul]
  have hQ := congrArg (· * diag2 e) (tensorV_cas_quadratic ρ hEF)
  simp only [add_mul, sub_mul, zero_mul, smul_mul_assoc, mul_assoc, one_mul] at hQ
  rw [hDYw, hDDw] at hQ
  have a1 : qp q (m + 1 + 1) = qp q (m + 1) * qp q 1 := qp_add q _ _
  have a2 : qp q (-(m + 1 + 1)) = qp q (-(m + 1)) * qp q (-1) := by rw [← qp_add]; congr 1; ring
  have a3 : qp q (m - 1 + 1) = qp q (m + 1) * qp q (-1) := by rw [← qp_add]; congr 1; ring
  have a4 : qp q (-(m - 1 + 1)) = qp q (-(m + 1)) * qp q 1 := by rw [← qp_add]; congr 1; ring
  have a5 : qp q (m + 1) * qp q (-(m + 1)) = (1 : R) := by rw [← qp_add, add_neg_cancel, qp_zero]
  have hs1 : casZ q (m + 1) + casZ q (m - 1) = (qp q 1 + qp q (-1)) * casZ q m := by
    simp only [casZ]; rw [a1, a2, a3, a4]; ring
  have hs2 : casZ q (m + 1) * casZ q (m - 1) = casZ q m * casZ q m + hq q ^ 2 := by
    simp only [casZ, hq]; rw [a1, a2, a3, a4]
    linear_combination (qp q (m + 1) ^ 2 + qp q (-(m + 1)) ^ 2 + 2) * hxy
      + (qp q 1 ^ 2 + qp q (-1) ^ 2 - 2) * a5
  have hA : aeval ρ.tensorV.cas ((X - C (casZ q (m + 1))) * (X - C (casZ q (m - 1)))) =
      ρ.tensorV.cas * ρ.tensorV.cas - (casZ q (m + 1) + casZ q (m - 1)) • ρ.tensorV.cas
        + (casZ q (m + 1) * casZ q (m - 1)) • (1 : Matrix (Fin 2) (Fin 2) A) := by
    simp only [map_mul, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub,
      smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
    module
  rw [hA, hs1, hs2, add_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, mul_assoc, add_smul,
    ← smul_smul]
  rw [← hQ]; abel

/-- **One step up the tower.** If `∏_k (C − cas(n − 2k))` kills the Casimir of `M`, then
`(C' − 2)·∏_k (C' − cas(n + 1 − 2k))` kills the Casimir of `M ⊗ V`. -/
theorem tensorV_nodal_two (ρ : UqRep q A) (hEF : ρ.EFrel) (hg : Generic q) (n : ℕ)
    (hC : aeval ρ.cas (Lagrange.nodal Finset.univ (casPts q n)) = 0) :
    aeval ρ.tensorV.cas ((X - C 2) * Lagrange.nodal Finset.univ (casPts q (n + 1))) = 0 := by
  have hc := (lagIdem_complete ρ.cas (casPts q n) (casPts_sub_isUnit hg n) hC).complete
  rw [← mul_one (aeval _ _), ← diag2_one, ← hc, diag2_sum, Finset.mul_sum]
  refine Finset.sum_eq_zero (fun k _ => ?_)
  have hk := k.2
  have he : ρ.cas * lagIdem ρ.cas (casPts q n) k =
      casZ q ((n : ℤ) - 2 * (k : ℕ)) • lagIdem ρ.cas (casPts q n) k := by
    rw [mul_lagIdem _ _ hC, casPts_eq]
  have hw := tensorV_cas_block ρ hEF _ _ he
  refine aeval_mul_eq_zero_of_two_roots _ _ _ _ (casZ_sub_isUnit hg (by omega) (by omega)) hw _
    ?_ ?_
  · have ha : casZ q ((n : ℤ) - 2 * (k : ℕ) + 1) = casPts q (n + 1) ⟨k, by omega⟩ := by
      rw [casPts_eq]; congr 1; push_cast; ring
    rw [ha, eval_mul, Lagrange.eval_nodal_at_node (Finset.mem_univ _), mul_zero]
  · by_cases h0 : 2 * (k : ℕ) = n
    · have : casZ q ((n : ℤ) - 2 * (k : ℕ) - 1) = 2 := by
        rw [← casZ_neg_one (q := q)]; congr 1; omega
      rw [this, eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul]
    · have hb : casZ q ((n : ℤ) - 2 * (k : ℕ) - 1) = casPts q (n + 1) ⟨k + 1, by omega⟩ := by
        rw [casPts_eq]; congr 1; push_cast; ring
      rw [hb, eval_mul, Lagrange.eval_nodal_at_node (Finset.mem_univ _), mul_zero]

end Step

/-! ### The Casimir minimal polynomial on `V^{⊗n}`, and the duality data unconditionally -/

section Main

open Polynomial

theorem two_sub_casPts_isUnit (hg : Generic q) (n : ℕ) (i : Fin (n / 2 + 1)) :
    IsUnit ((2 : R) - casPts q n i) := by
  rw [← casZ_neg_one (q := q), casPts_eq]
  have := i.2
  exact casZ_sub_isUnit hg (by omega) (by omega)

/-- **The Casimir minimal polynomial on `V^{⊗n}`**, every `n`, `q` generic:
`∏_{k ≤ n/2} (C − cas(n − 2k)) = 0`. -/
theorem tower_cas_nodal (hg : Generic q) :
    ∀ n : ℕ, aeval (tower q n).ρ.cas (Lagrange.nodal Finset.univ (casPts q n)) = 0
  | 0 => by
    show aeval (trivialRep (q := q)).cas (Lagrange.nodal Finset.univ (casPts q 0)) = 0
    unfold Lagrange.nodal
    rw [Fin.prod_univ_one]
    simp [UqRep.cas, trivialRep, casPts, cas]
  | n + 1 =>
    nodal_of_nodal_mul_two (tower q (n + 1)).ρ (tower_EFrel (n + 1)) hg (n + 1) (n + 2)
      (tower_E_nil (n + 1)) (tower_F_nil (n + 1)) (tower_K_nodal (n + 1)) (casPts q (n + 1))
      (casPts_sub_isUnit hg (n + 1)) (two_sub_casPts_isUnit hg (n + 1))
      (tensorV_nodal_two (tower q n).ρ (tower_EFrel n) hg n (tower_cas_nodal hg n))

/-- **The Jimbo duality data on `V^{⊗n}` for every `n`, with no hypothesis beyond `q` generic.**
The isotypic idempotents are polynomials in the Casimir, and the Jucys–Murphy sum acts on the
`k`-th block by the two-row content sum. -/
noncomputable def jimboTowerGeneric (hg : Generic q) (n : ℕ) : TwoRowJimboData q (tower q n).A n :=
  jimboTower n (hg 2 (by norm_num)) (casPts_sub_isUnit hg n) (tower_cas_nodal hg n)

end Main

end QOU.Nuclear.JimboEveryN
