import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.LinearCombination
import QOU.StandardModel.GaugeSelfCouplingBracket

/-!
# Inserting a vertex word into a braid: what the action sees, and what it cannot change

Audit: `docs/audits/2026-12-27-review-of-the-classified-vertex-operators.md`. The particle–word
assignments (`W = σ⁴`, `Z = σ⁶`, `H = σ⁸`, gluon pair `σ²`) are the corpus ansatz, not proved here.
Everything is over a commutative ring `R`, with `s * s = h • s + 1`.

* `insertion_gap`: let `x₁ y₁` and `x₂ y₂` be two cuts of one word with the same action. Inserting
  `s ^ (n+1)` at the two cuts gives actions that differ by `f_{n+1}` times the difference for a single
  crossing. So the cut of least action is the same for `W`, `Z`, `H` and the gluon pair
  (`insertion_order`, for an ordered ring with `h > 0`).
* `weakVertex_sq`: the weak vertex `q⁻¹ Π_L - q⁻¹ Π_R`, cleared of `[2]`, squares to a scalar.
* `conjugate_insertion`: sliding an insertion through `k` crossings changes the action by a term in
  `(-q²)^k`, so a minimum over all insertions of one word need not exist.
* `label_commute`: an operator on the strands commutes with every operator on a separate label.
  Every word commutes with strangeness when the generation is a label outside the braid.
* `pair_operator_on_kernel`: an operator `a + b c∘e` on a pair is the scalar `a` on `ker e`. The
  pion and the kaon both lie in the flavour octet `ker e`, so it does not separate them.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VertexInsertion

open QOU.StandardModel.GaugeSelfCouplingBracket

section Insertion

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The action with `s ^ (n+1)` inserted between `x` and `y`. -/
theorem insertion_value (τ : A →ₗ[R] R) (h : R) (s x y : A) (hs : s * s = h • s + 1) (n : ℕ) :
    τ (x * s ^ (n + 1) * y) = coeffF h (n + 1) * τ (x * s * y) + coeffF h n * τ (x * y) := by
  rw [pow_succ_eq h s hs n, Algebra.algebraMap_eq_smul_one]
  simp [mul_add, add_mul]

/-- Two cuts, with letters `s` and `t`, of words with the same action. -/
theorem insertion_gap (τ : A →ₗ[R] R) (h : R) (s t x₁ y₁ x₂ y₂ : A)
    (hs : s * s = h • s + 1) (ht : t * t = h • t + 1) (hw : τ (x₁ * y₁) = τ (x₂ * y₂)) (n : ℕ) :
    τ (x₁ * s ^ (n + 1) * y₁) - τ (x₂ * t ^ (n + 1) * y₂)
      = coeffF h (n + 1) * (τ (x₁ * s * y₁) - τ (x₂ * t * y₂)) := by
  rw [insertion_value τ h s x₁ y₁ hs, insertion_value τ h t x₂ y₂ ht, hw]
  ring

end Insertion

section Order

variable {R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Ring A] [Algebra R A]

theorem coeffF_nonneg_pos (h : R) (hh : 0 < h) :
    ∀ n : ℕ, 0 ≤ coeffF h n ∧ 0 < coeffF h (n + 1)
  | 0 => by simp [coeffF]
  | (n + 1) => by
    obtain ⟨h0, h1⟩ := coeffF_nonneg_pos h hh n
    refine ⟨h1.le, ?_⟩
    simp only [coeffF]
    exact add_pos_of_pos_of_nonneg (mul_pos hh h1) h0

/-- **The cut of least action does not depend on the boson.** For `h > 0`, one cut is at most the
other after inserting `s ^ (n+1)` exactly when it is so after inserting one crossing. -/
theorem insertion_order (τ : A →ₗ[R] R) (h : R) (hh : 0 < h) (s t x₁ y₁ x₂ y₂ : A)
    (hs : s * s = h • s + 1) (ht : t * t = h • t + 1) (hw : τ (x₁ * y₁) = τ (x₂ * y₂)) (n : ℕ) :
    τ (x₁ * s ^ (n + 1) * y₁) ≤ τ (x₂ * t ^ (n + 1) * y₂)
      ↔ τ (x₁ * s * y₁) ≤ τ (x₂ * t * y₂) := by
  have hf := (coeffF_nonneg_pos h hh n).2
  have hg := insertion_gap τ h s t x₁ y₁ x₂ y₂ hs ht hw n
  rw [← sub_nonpos, hg, ← sub_nonpos (b := τ (x₂ * t * y₂))]
  constructor
  · intro H
    by_contra hc
    exact absurd (mul_pos hf (not_le.mp hc)) (not_lt.mpr H)
  · intro H
    exact mul_nonpos_of_nonneg_of_nonpos hf.le H

end Order

section Weak

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `[2] W = q⁻¹ (s + q⁻¹) - q⁻¹ (q - s)`; its square is `[2]² q⁻²`. So two weak vertices on one
crossing compose to a scalar. -/
theorem weakVertex_sq (q qi : R) (hq : q * qi = 1) (s : A) (hs : s * s = (q - qi) • s + 1) :
    (qi • piL qi s - qi • piR q s) * (qi • piL qi s - qi • piR q s)
      = ((q + qi) ^ 2 * qi ^ 2) • (1 : A) := by
  have e : qi • piL qi s - qi • piR q s = (2 * qi) • s + (qi * qi - 1) • (1 : A) := by
    have : qi * q = 1 := by rw [mul_comm, hq]
    simp only [piL, piR, smul_add, smul_sub, smul_smul, this]
    module
  rw [e]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hs, smul_add,
    smul_smul]
  have c1 : 2 * qi * (2 * qi) * (q - qi) + 2 * qi * (qi * qi - 1) + (qi * qi - 1) * (2 * qi) = 0 := by
    linear_combination (4 * qi) * hq
  have c2 : 2 * qi * (2 * qi) + (qi * qi - 1) * (qi * qi - 1) = (q + qi) ^ 2 * qi ^ 2 := by
    linear_combination (-(q * qi) - 1 - 2 * qi ^ 2) * hq
  rw [← c2]
  have c1' : (2 * qi * (2 * qi * (q - qi)) + 2 * qi * (qi * qi - 1) + (qi * qi - 1) * (2 * qi)) • s
      = 0 := by rw [← mul_assoc, c1, zero_smul]
  rw [← sub_eq_zero, ← c1']
  module

end Weak

section Conjugate

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

theorem pow_mul_piL (q qi : R) (hq : q * qi = 1) (s : A) (hs : s * s = (q - qi) • s + 1) (k : ℕ) :
    s ^ k * piL qi s = q ^ k • piL qi s := by
  have h1 : s * piL qi s = q • piL qi s := by
    simp only [piL, mul_add, mul_smul_comm, mul_one, hs, smul_add, smul_smul, hq]
    module
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, mul_assoc, h1, mul_smul_comm, ih, smul_smul, pow_succ']

theorem pow_mul_piR (q qi : R) (hq : q * qi = 1) (s : A) (hs : s * s = (q - qi) • s + 1) (k : ℕ) :
    s ^ k * piR q s = (-qi) ^ k • piR q s := by
  have hq' : qi * q = 1 := by rw [mul_comm, hq]
  have h1 : s * piR q s = (-qi) • piR q s := by
    simp only [piR, mul_sub, mul_smul_comm, mul_one, hs, smul_sub, smul_smul, neg_mul, hq']
    module
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, mul_assoc, h1, mul_smul_comm, ih, smul_smul, pow_succ']

/-- **Sliding an insertion through `k` crossings.** With `t = s⁻¹`, the action of `a s^k b t^k` is a
constant plus a multiple of `(-q²)^k` and one of `(-q⁻²)^k`. So for `q > 1` and a nonzero middle
term it has no lower bound in `k`: a minimum over all insertions of one word need not exist. -/
theorem conjugate_insertion (τ : A →ₗ[R] R) (q qi : R) (hq : q * qi = 1) (s t a b : A)
    (hs : s * s = (q - qi) • s + 1) (ht : t * s = 1) (k : ℕ) :
    (q + qi) ^ 2 * τ (a * s ^ k * b * t ^ k)
      = τ (a * piL qi s * b * piL qi s) + τ (a * piR q s * b * piR q s)
        + (-(q * q)) ^ k * τ (a * piL qi s * b * piR q s)
        + (-(qi * qi)) ^ k * τ (a * piR q s * b * piL qi s) := by
  have hq' : qi * q = 1 := by rw [mul_comm, hq]
  have hsum : piL qi s + piR q s = (q + qi) • (1 : A) := by simp only [piL, piR]; module
  have hts : ∀ k : ℕ, t ^ k * s ^ k = 1 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, pow_succ', mul_assoc, ← mul_assoc t s, ht, one_mul, ih]
  have tL : t ^ k * piL qi s = qi ^ k • piL qi s := by
    have := congrArg (fun x => qi ^ k • (t ^ k * x)) (pow_mul_piL q qi hq s hs k)
    simp only [← mul_assoc, hts, one_mul, mul_smul_comm, smul_smul, ← mul_pow, hq', one_pow,
      one_smul] at this
    exact this.symm
  have tR : t ^ k * piR q s = (-q) ^ k • piR q s := by
    have := congrArg (fun x => (-q) ^ k • (t ^ k * x)) (pow_mul_piR q qi hq s hs k)
    simp only [← mul_assoc, hts, one_mul, mul_smul_comm, smul_smul, ← mul_pow, neg_mul_neg, hq,
      one_pow, one_smul] at this
    exact this.symm
  have key : (q + qi) ^ 2 • (a * s ^ k * b * t ^ k)
      = a * (s ^ k * (piL qi s + piR q s)) * b * (t ^ k * (piL qi s + piR q s)) := by
    rw [hsum]
    simp only [mul_smul_comm, mul_one, smul_mul_assoc, smul_smul, pow_two]
  rw [← smul_eq_mul, ← map_smul, key, mul_add (s ^ k), mul_add (t ^ k), pow_mul_piL q qi hq s hs,
    pow_mul_piR q qi hq s hs, tL, tR]
  have e1 : q ^ k * qi ^ k = 1 := by rw [← mul_pow, hq, one_pow]
  have e2 : (-qi) ^ k * (-q) ^ k = 1 := by rw [← mul_pow, neg_mul_neg, hq', one_pow]
  have e3 : q ^ k * (-q) ^ k = (-(q * q)) ^ k := by rw [← mul_pow, mul_neg]
  have e4 : (-qi) ^ k * qi ^ k = (-(qi * qi)) ^ k := by rw [← mul_pow, neg_mul]
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add, map_smul,
    smul_eq_mul, ← e3, ← e4]
  linear_combination τ (a * piL qi s * b * piL qi s) * e1 + τ (a * piR q s * b * piR q s) * e2

end Conjugate

section Label

open TensorProduct

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup G] [Module R G]

/-- Operators on the strands commute with operators on the label. -/
theorem label_commute (X : Module.End R M) (S : Module.End R G) :
    (TensorProduct.map X LinearMap.id) ∘ₗ (TensorProduct.map (LinearMap.id : M →ₗ[R] M) S)
      = (TensorProduct.map LinearMap.id S) ∘ₗ (TensorProduct.map X LinearMap.id) := by
  ext m g
  simp

/-- An operator `a + b c∘e` on a pair acts on `ker e` by the scalar `a`. -/
theorem pair_operator_on_kernel (e : M →ₗ[R] R) (c : R →ₗ[R] M) (a b : R) (v : M) (hv : e v = 0) :
    (a • (LinearMap.id : M →ₗ[R] M) + b • (c ∘ₗ e)) v = a • v := by
  simp [hv]

end Label

end QOU.StandardModel.VertexInsertion
