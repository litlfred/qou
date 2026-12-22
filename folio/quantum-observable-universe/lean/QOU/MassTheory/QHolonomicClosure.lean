import QOU.MassTheory.ColouredJonesQHolonomic
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Monic

/-!
# Closure properties of `q`-holonomic sequences — first bricks

Work item `qou-2820` (owner card 2026-12-22, "Conjecture + start q-holonomic layer"). Garoufalidis
and Lê (2005, Theorem 1) deduce that every coloured Jones function is `q`-holonomic from closure
properties of `q`-holonomic sequences (Zeilberger's holonomic theory): the class is closed under
shifts, scalar and `q^n` multiples, sums, products and definite proper `q`-hypergeometric sums.
`ColouredJonesQHolonomic` has the definite-sum step (the Wilf–Zeilberger form) and the unknot and
trefoil. This file starts the closure layer with the elementary closures:

* `isQHolonomic_smul`: `n ↦ c · J n`.
* `isQHolonomic_shift`: `n ↦ J (n + 1)`, for `q` a non-zero-divisor.
* `isQHolonomic_mul_qpow`: `n ↦ q^n · J n`, for `q` a non-zero-divisor.
* `isQHolonomic_of_eventually`: an operator that annihilates `J` from some `n` on suffices.

Closure under sums and products, which need linear algebra over the field `K(Q)` of rational
functions, is the next step and is not done here.

Ring-first: `[CommRing R]`; `q` regular (`IsRegular q`) where an operator is rescaled.
-/

namespace QOU.MassTheory.ColouredJonesQHolonomic

open Polynomial

variable {R : Type*} [CommRing R]

/-- **Scalar multiples.** -/
theorem isQHolonomic_smul (q c : R) {J : ℕ → R} (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => c * J n) := by
  obtain ⟨P, hP⟩ := hJ
  refine ⟨P, fun n => ?_⟩
  have h := hP n
  simp only [QDiffOp.act] at h ⊢
  calc ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * (c * J (n + j.val))
      = c * ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * J (n + j.val) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    _ = 0 := by rw [h, mul_zero]

/-- Rescaling the variable by a regular `q` keeps a nonzero polynomial nonzero. -/
theorem comp_C_mul_X_ne_zero {q : R} (hq : IsRegular q) {p : R[X]} (hp : p ≠ 0) :
    p.comp (C q * X) ≠ 0 := by
  intro h
  apply hp
  ext k
  have hk := congrArg (fun r : R[X] => r.coeff k) h
  simp only [coeff_zero] at hk
  have hcoef : (p.comp (C q * X)).coeff k = q ^ k * p.coeff k := by
    rw [comp_C_mul_X_coeff]; ring
  rw [hcoef] at hk
  rw [coeff_zero]
  exact (hq.pow k).left (by simpa using hk)

/-- **Shift.** If `J` is `q`-holonomic and `q` is regular, so is `n ↦ J (n + 1)`. -/
theorem isQHolonomic_shift {q : R} (hq : IsRegular q) {J : ℕ → R} (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => J (n + 1)) := by
  obtain ⟨P, hP⟩ := hJ
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => (P.coeff j).comp (C q * X),
    ⟨j₀, comp_C_mul_X_ne_zero hq hj₀⟩⟩, fun n => ?_⟩
  have h := hP (n + 1)
  simp only [QDiffOp.act] at h ⊢
  rw [← h]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [eval_comp, eval_mul, eval_C, eval_X, ← pow_succ']
  congr 2
  omega

/-- **Multiplication by `q^n`.** If `J` is `q`-holonomic and `q` is regular, so is
`n ↦ q^n · J n`: multiply the relation at `n` by `q^{n+d}` and give the `j`-th coefficient the
factor `q^{d-j}`. -/
theorem isQHolonomic_mul_qpow {q : R} (hq : IsRegular q) {J : ℕ → R}
    (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => q ^ n * J n) := by
  obtain ⟨P, hP⟩ := hJ
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => C (q ^ (P.order - j.val)) * P.coeff j,
    ⟨j₀, ?_⟩⟩, fun n => ?_⟩
  · intro h
    apply hj₀
    ext k
    have hk := congrArg (fun r : R[X] => r.coeff k) h
    simp only [coeff_C_mul, coeff_zero] at hk
    rw [coeff_zero]
    exact (hq.pow _).left (by simpa using hk)
  · have h := hP n
    simp only [QDiffOp.act] at h ⊢
    have key : ∀ j : Fin (P.order + 1),
        (C (q ^ (P.order - j.val)) * P.coeff j).eval (q ^ n) * (q ^ (n + j.val) * J (n + j.val))
          = q ^ (n + P.order) * ((P.coeff j).eval (q ^ n) * J (n + j.val)) := by
      intro j
      have hj : j.val ≤ P.order := Nat.lt_succ_iff.mp j.isLt
      rw [eval_mul, eval_C]
      have : q ^ (P.order - j.val) * q ^ (n + j.val) = q ^ (n + P.order) := by
        rw [← pow_add]; congr 1; omega
      linear_combination ((P.coeff j).eval (q ^ n) * J (n + j.val)) * this
    rw [Finset.sum_congr rfl fun j _ => key j, ← Finset.mul_sum, h, mul_zero]

/-- **Eventual annihilation suffices.** If a nontrivial operator annihilates `J` from some `N` on,
then `J` is `q`-holonomic: multiply every coefficient by the monic polynomial
`∏_{k<N} (Q − q^k)`, which vanishes at `Q = q^n` for each `n < N`. This is what lets closure
arguments clear denominators that vanish at finitely many `n`. -/
theorem isQHolonomic_of_eventually (q : R) {J : ℕ → R} (P : QDiffOp R) (N : ℕ)
    (hP : ∀ n, N ≤ n → P.act q J n = 0) : IsQHolonomic R q J := by
  classical
  set m : R[X] := ∏ k ∈ Finset.range N, (X - C (q ^ k)) with hm
  have hmon : m.Monic := monic_prod_of_monic _ _ fun k _ => monic_X_sub_C _
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => m * P.coeff j, ⟨j₀, ?_⟩⟩, fun n => ?_⟩
  · intro h
    exact hj₀ (hmon.mul_right_eq_zero_iff.mp h)
  · simp only [QDiffOp.act, eval_mul]
    by_cases hn : N ≤ n
    · have h := hP n hn
      simp only [QDiffOp.act] at h
      rw [← Finset.sum_congr rfl fun j _ => (mul_assoc (m.eval (q ^ n)) _ _).symm,
        ← Finset.mul_sum, h, mul_zero]
    · have hz : m.eval (q ^ n) = 0 := by
        rw [hm, eval_prod]
        exact Finset.prod_eq_zero (Finset.mem_range.mpr (not_le.mp hn)) (by simp)
      simp [hz]

end QOU.MassTheory.ColouredJonesQHolonomic
