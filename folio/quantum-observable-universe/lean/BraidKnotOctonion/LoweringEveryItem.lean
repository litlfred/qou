import QOU.Core.QPochhammerPartialFractions
import QOU.Nuclear.LoweringBijectiveEveryN

/-!
# Lowering between opposite weights: every item in one theorem

`lowering_every_item` states the page "lowering is inverted between opposite weights" for vectors.
The operators of level `n` of the tower act on `V^{⊗ n}`; the statement is for every module `M` over
that algebra of operators, so `V^{⊗ n}` is one case. For every weight `j`, the product
`h^{2m} E^m F^m` acts on a vector of weight `j` as a product of differences of the Casimir operator;
`F^m` is a bijection from weight `m` to weight `-m` with an explicit inverse; and an operator that
commutes with `E`, `F`, `K` has the same trace on opposite weights.

The step from operators to vectors: a vector of weight `q^j` is fixed by the spectral idempotent of
`K` at `q^j`, and it is zero when `q^j` is not one of the weights `q^{n - 2i}`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.LoweringBijective

open Polynomial QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.JimboEveryN

variable {R : Type u} [CommRing R] {q : Rˣ}

/-- A polynomial in `x` acts on an eigenvector of `x` by its value at the eigenvalue. -/
theorem aeval_smul_eigen {A M : Type*} [Ring A] [Algebra R A] [AddCommGroup M] [Module A M]
    [Module R M] [IsScalarTower R A M] (x : A) {v : M} {μ : R} (hv : x • v = μ • v) (p : R[X]) :
    aeval x p • v = eval μ p • v := by
  haveI : SMulCommClass A R M := ⟨fun a r m => by
    rw [← algebraMap_smul A r (a • m), ← algebraMap_smul A r m, smul_smul, smul_smul,
      Algebra.commutes]⟩
  induction p using Polynomial.induction_on' with
  | add p₁ p₂ h₁ h₂ => rw [map_add, add_smul, h₁, h₂, eval_add, add_smul]
  | monomial k a =>
    have hk : x ^ k • v = μ ^ k • v := by
      induction k with
      | zero => rw [pow_zero, pow_zero, one_smul, one_smul]
      | succ k ih => rw [pow_succ', mul_smul, ih, smul_comm, hv, smul_smul, pow_succ]
    rw [aeval_monomial, ← Algebra.smul_def, smul_assoc, hk, eval_monomial, smul_smul]

section Vectors

variable (n : ℕ) {M : Type*} [AddCommGroup M] [Module (tower q n).A M] [Module R M]
  [IsScalarTower R (tower q n).A M]

/-- A vector of weight `q^j` is `P v` for an operator `P` of weight `q^j`. -/
theorem exists_weight_operator (hg : Generic q) {v : M} {j : ℤ}
    (hv : (tower q n).ρ.K • v = qp q j • v) :
    ∃ P : (tower q n).A, (tower q n).ρ.K * P = qp q j • P ∧ P • v = v := by
  if h : ∃ i : Fin (n + 1), j = (n : ℤ) - 2 * (i : ℕ) then
    obtain ⟨i, rfl⟩ := h
    refine ⟨lagIdem (tower q n).ρ.K (wPts q n) i, ?_, ?_⟩
    · have := aeval_mul_lagIdem (tower q n).ρ.K (wPts q n) (tower_K_nodal n) X i
      rwa [aeval_X, eval_X] at this
    · rw [lagIdem, aeval_smul_eigen (tower q n).ρ.K hv]
      change eval (wPts q n i) _ • v = v
      rw [eval_lagBasis_self _ (wPts_sub_isUnit hg n), one_smul]
  else
    have h0 := aeval_smul_eigen (tower q n).ρ.K hv (Lagrange.nodal Finset.univ (wPts q n))
    rw [tower_K_nodal, zero_smul, Lagrange.eval_nodal] at h0
    have hu : IsUnit (∏ i : Fin (n + 1), (qp q j - wPts q n i)) := by
      refine IsUnit.prod_univ_iff.2 fun i => ?_
      have e : qp q j - wPts q n i =
          qp q ((n : ℤ) - 2 * (i : ℕ)) * (qp q (j - ((n : ℤ) - 2 * (i : ℕ))) - 1) := by
        rw [wPts, mul_sub, ← qp_add, mul_one]; congr 2; ring
      rw [e]
      exact (qp_isUnit q _).mul (hg _ (sub_ne_zero.2 fun hj => h ⟨i, hj⟩))
    have hv0 : v = 0 := (hu.smul_eq_zero).1 h0.symm
    exact ⟨0, by rw [mul_zero, smul_zero], by rw [hv0, smul_zero]⟩

/-- The inverse of `F^m` from weight `-m` to weight `m`: `h^{2m} G_m E^m`, where `G_m` is the sum
over the blocks `n - 2k ≥ m` of the idempotent of the block over the product of the
`c_{n-2k} - c_{m-2-2i}`. -/
noncomputable def raiseBack (q : Rˣ) (n m : ℕ) : (tower q n).A :=
  hq q ^ (2 * m) • ((Finset.sum ((Finset.univ : Finset (Fin (n / 2 + 1))).filter
      (fun k : Fin (n / 2 + 1) => (m : ℤ) ≤ (n : ℤ) - 2 * (k : ℕ))) fun k =>
    (∏ i ∈ Finset.range m, Ring.inverse (cas q (n - 2 * (k : ℕ)) - casZ q ((m : ℤ) - 2 - 2 * i))) •
      lagIdem (tower q n).ρ.cas (casPts q n) k) * (tower q n).ρ.E ^ m)

theorem raiseBack_eq (q : Rˣ) (n m : ℕ) :
    raiseBack q n m = hq q ^ (2 * m) • (Gel q (tower q n).ρ.cas n m * (tower q n).ρ.E ^ m) := by
  rw [raiseBack, Gel, Finset.sum_filter]
  congr 2
  refine Finset.sum_congr rfl fun k _ => ?_
  split_ifs
  · have e : ∀ i ∈ Finset.range m,
        Ring.inverse (cas q (n - 2 * (k : ℕ)) - casZ q ((m : ℤ) - 2 - 2 * i)) =
          Ring.inverse (eval (casPts q n k) (X - C (casZ q ((m : ℤ) - 2 - 2 * (i : ℤ))))) :=
      fun i _ => by rw [eval_sub, eval_X, eval_C, casPts]
    rw [Finset.prod_congr rfl e, QOU.Core.QPochhammerPartialFractions.inverse_prod, Qpoly, eval_prod]
  · rw [zero_smul]

/-- **Lowering between opposite weights.** -/
theorem lowering_every_item (hg : ∀ a : ℤ, a ≠ 0 → IsUnit (qp q a - 1 : R)) :
    (∀ (j : ℤ) (m : ℕ) (v : M), (tower q n).ρ.K • v = qp q j • v →
      (hq q ^ (2 * m) • ((tower q n).ρ.E ^ m * (tower q n).ρ.F ^ m)) • v =
        aeval (tower q n).ρ.cas
          (∏ i ∈ Finset.range m, (X - C (casZ q (j - 2 - 2 * (i : ℤ))))) • v) ∧
    (∀ m : ℕ,
      Set.BijOn (fun v : M => (tower q n).ρ.F ^ m • v)
        {v | (tower q n).ρ.K • v = qp q m • v} {v | (tower q n).ρ.K • v = qp q (-(m : ℤ)) • v} ∧
      (∀ v : M, (tower q n).ρ.K • v = qp q m • v →
        raiseBack q n m • (tower q n).ρ.F ^ m • v = v) ∧
      (∀ v : M, (tower q n).ρ.K • v = qp q (-(m : ℤ)) • v →
        (tower q n).ρ.K • raiseBack q n m • v = qp q m • raiseBack q n m • v ∧
          (tower q n).ρ.F ^ m • raiseBack q n m • v = v)) ∧
    (∀ Y : (tower q n).A, Y * (tower q n).ρ.E = (tower q n).ρ.E * Y →
      Y * (tower q n).ρ.F = (tower q n).ρ.F * Y → Y * (tower q n).ρ.K = (tower q n).ρ.K * Y →
      ∀ i : Fin (n + 1),
        fullTrace q n (Y * lagIdem (tower q n).ρ.K (wPts q n) i) =
          fullTrace q n (Y * lagIdem (tower q n).ρ.K (wPts q n) i.rev)) := by
  have hEF := tower_EFrel (q := q) n
  have hC := tower_cas_nodal (q := q) hg n
  have hdown : ∀ (m : ℕ) (v : M), (tower q n).ρ.K • v = qp q m • v →
      (tower q n).ρ.K • (tower q n).ρ.F ^ m • v = qp q (-(m : ℤ)) • (tower q n).ρ.F ^ m • v ∧
        raiseBack q n m • (tower q n).ρ.F ^ m • v = v := fun m v hv => by
    obtain ⟨P, hP, hPv⟩ := exists_weight_operator n hg hv
    have h1 := F_pow_weight (tower q n).ρ hP m
    rw [show (m : ℤ) - 2 * m = -m by ring] at h1
    have h2 := Phi_F (tower q n).ρ hEF hg n m (tower_E_nil n) hC hP
    rw [← raiseBack_eq] at h2
    rw [← hPv]
    constructor
    · rw [← mul_smul, ← mul_smul, mul_assoc, h1, smul_assoc, ← mul_smul]
    · rw [← mul_smul, ← mul_smul, mul_assoc, h2]
  have hup : ∀ (m : ℕ) (v : M), (tower q n).ρ.K • v = qp q (-(m : ℤ)) • v →
      (tower q n).ρ.K • raiseBack q n m • v = qp q m • raiseBack q n m • v ∧
        (tower q n).ρ.F ^ m • raiseBack q n m • v = v := fun m v hv => by
    obtain ⟨P, hP, hPv⟩ := exists_weight_operator n hg hv
    have h1 := K_Phi (tower q n).ρ n m hP
    have h2 := F_Phi (tower q n).ρ hEF hg n m (tower_F_nil n) hC hP
    rw [← raiseBack_eq] at h1 h2
    rw [← hPv]
    constructor
    · rw [← mul_smul, ← mul_smul, mul_assoc, h1, smul_assoc, ← mul_smul]
    · rw [← mul_smul, ← mul_smul, mul_assoc, h2]
  refine ⟨fun j m v hv => ?_, fun m => ⟨⟨fun v hv => (hdown m v hv).1, fun v hv w hw h => ?_,
    fun v hv => ⟨_, (hup m v hv).1, (hup m v hv).2⟩⟩, fun v hv => (hdown m v hv).2, hup m⟩,
    fun Y hE hF hK i => ?_⟩
  · obtain ⟨P, hP, hPv⟩ := exists_weight_operator n hg hv
    have h := EkFk_weight (tower q n).ρ hEF hP m
    rw [← mul_assoc, ← smul_mul_assoc] at h
    conv_lhs => rw [← hPv, smul_smul, h, mul_smul, hPv]
    rfl
  · have h' := congrArg (fun x => raiseBack q n m • x) h
    simp only at h'
    rwa [(hdown m v hv).2, (hdown m w hw).2] at h'
  · refine weightTrace_rev hg n Y ⟨hE, hF, hK, ?_⟩ i
    calc Y * (tower q n).ρ.Ki
        = (tower q n).ρ.Ki * ((tower q n).ρ.K * Y) * (tower q n).ρ.Ki := by
          rw [← mul_assoc, (tower q n).ρ.Ki_K, one_mul]
      _ = (tower q n).ρ.Ki * Y := by
          rw [← hK, mul_assoc, mul_assoc, (tower q n).ρ.K_Ki, mul_one]

end Vectors

end QOU.Nuclear.LoweringBijective
