import QCalculus.PolynomialKernelMonomial
import Mathlib.Algebra.LinearRecurrence
import Mathlib.Algebra.Field.IsField

/-!
# Two conditions that leave one term: every item of the page

One theorem for the page `mass-habiro-plancherel/binding-series-one-body-order`: a sequence that is
eventually the periods of an operator of finite rank, and whose generating series solves
`G(q x) = R(x) G(x)` with a polynomial `R`, has at most one non-zero term. Then `G = c x^k` and
`R = q^k`. Each condition alone allows many sequences.
-/

set_option autoImplicit false

namespace QCalculus.PolynomialKernel

open Polynomial

/-- A solution of a recurrence with constant coefficients is the periods of its companion operator. -/
theorem periods_of_recurrence {K : Type*} [CommRing K] (E : LinearRecurrence K) (h0 : 0 < E.order)
    {B : ℕ → K} (hB : E.IsSolution B) (n : ℕ) :
    B n = LinearMap.proj (R := K) (φ := fun _ : Fin E.order => K) ⟨0, h0⟩
      ((E.tupleSucc ^ n) fun i => B i) := by
  have h : ∀ n, (E.tupleSucc ^ n) (fun i => B i) = fun i : Fin E.order => B (n + i) := by
    intro n
    induction n with
    | zero => funext i; simp
    | succ n ih =>
      rw [pow_succ', Module.End.mul_apply, ih]
      funext i
      show (if h : (i : ℕ) + 1 < E.order then B (n + (i + 1)) else ∑ j, E.coeffs j * B (n + j)) = _
      split_ifs with hi
      · congr 1; ring
      · rw [← hB n]
        congr 1
        omega
  rw [h n]
  simp

/-- The solution `B_n = 1 / ((1 - q) ⋯ (1 - q^n))` of `G(q x) = (1 - x) G(x)`. -/
theorem exists_qexp {K : Type*} [CommRing K] (hK : IsField K) {q : K}
    (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) :
    ∃ B : ℕ → K, (∀ n, B n * ∏ i ∈ Finset.range n, (1 - q ^ (i + 1)) = 1) ∧
      PowerSeries.rescale q (PowerSeries.mk B) = ((1 - X : K[X]) : PowerSeries K) * PowerSeries.mk B := by
  have hinv : ∀ n : ℕ, ∃ c : K, (1 - q ^ (n + 1)) * c = 1 := fun n =>
    hK.mul_inv_cancel (sub_ne_zero.2 (hroot _ n.succ_pos).symm)
  choose c hc using hinv
  refine ⟨fun n => ∏ i ∈ Finset.range n, c i, fun n => ?_, ?_⟩
  · rw [← Finset.prod_mul_distrib]
    exact Finset.prod_eq_one fun i _ => by rw [mul_comm, hc]
  · ext n
    rw [PowerSeries.coeff_rescale, PowerSeries.coeff_mk, Polynomial.coe_sub, Polynomial.coe_one,
      Polynomial.coe_X, sub_mul, one_mul, map_sub, PowerSeries.coeff_mk]
    cases n with
    | zero => simp
    | succ n =>
      rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk, Finset.prod_range_succ]
      linear_combination -(∏ i ∈ Finset.range n, c i) * hc n

/-- **At most one term.** Let `q` be a non-zero element of an integral domain `K` that is not a root of
unity.

1. If `B n = m φ(M^n v₀)` for all large `n`, for an endomorphism `M` of a finitely generated module, and
   the generating series `G` satisfies `G(q x) = R(x) G(x)` for a polynomial `R`, then at most one term
   of `B` is not zero.
2. If the term `B k` is not zero, then `G = B k x^k` and `R = q^k`. Conversely, `c x^k` satisfies the
   second condition with `R = q^k`.
3. The first condition alone allows every solution of a recurrence with constant coefficients.
4. The second alone allows `B n = 1 / ((1 - q) ⋯ (1 - q^n))` with `R = 1 - x`, if `K` is a field. -/
theorem binding_series_every_item {K : Type*} [CommRing K] [IsDomain K] {q : K} (hq : q ≠ 0)
    (hroot : ∀ n : ℕ, 0 < n → q ^ n ≠ 1) :
    (∀ {W : Type} [AddCommGroup W] [Module K W] [Module.Finite K W] (M : Module.End K W)
      (φ : W →ₗ[K] K) (v₀ : W) (m : K) (B : ℕ → K) (R : K[X]),
      (∃ N, ∀ n ≥ N, B n = m * φ ((M ^ n) v₀)) →
      PowerSeries.rescale q (PowerSeries.mk B) = R * PowerSeries.mk B →
        (∀ k l, B k ≠ 0 → B l ≠ 0 → k = l) ∧
        ∀ k, B k ≠ 0 → PowerSeries.mk B = PowerSeries.monomial k (B k) ∧ R = C (q ^ k)) ∧
    (∀ (c : K) (k : ℕ), PowerSeries.rescale q (PowerSeries.monomial k c) =
      ((C (q ^ k) : K[X]) : PowerSeries K) * PowerSeries.monomial k c) ∧
    (∀ E : LinearRecurrence K, 0 < E.order → ∀ B : ℕ → K, E.IsSolution B →
      ∃ (M : Module.End K (Fin E.order → K)) (φ : (Fin E.order → K) →ₗ[K] K) (v₀ : Fin E.order → K),
        ∀ n, B n = 1 * φ ((M ^ n) v₀)) ∧
    (IsField K → ∃ B : ℕ → K, (∀ n, B n * ∏ i ∈ Finset.range n, (1 - q ^ (i + 1)) = 1) ∧
      PowerSeries.rescale q (PowerSeries.mk B) = ((1 - X : K[X]) : PowerSeries K) * PowerSeries.mk B) := by
  have hmono : ∀ (c : K) (k : ℕ), PowerSeries.rescale q (PowerSeries.monomial k c) =
      ((C (q ^ k) : K[X]) : PowerSeries K) * PowerSeries.monomial k c := by
    intro c k
    ext n
    rw [PowerSeries.coeff_rescale, Polynomial.coe_C, PowerSeries.coeff_C_mul, PowerSeries.coeff_monomial]
    split_ifs with h
    · rw [h]
    · simp
  refine ⟨?_, hmono, fun E h0 B hB => ⟨E.tupleSucc, _, _, fun n => by
    rw [one_mul]; exact periods_of_recurrence E h0 hB n⟩, fun hK => exists_qexp hK hroot⟩
  intro W _ _ _ M φ v₀ m B R hB h
  obtain ⟨N, hN⟩ := hB
  have h1 : ∀ k l, B k ≠ 0 → B l ≠ 0 → k = l := fun k l hk hl =>
    periods_monomial hq hroot M φ v₀ m hN h hk hl
  refine ⟨h1, fun k hk => ?_⟩
  have hG : PowerSeries.mk B = PowerSeries.monomial k (B k) := by
    ext n
    rw [PowerSeries.coeff_mk, PowerSeries.coeff_monomial]
    split_ifs with hn
    · rw [hn]
    · by_contra hb
      exact hn (h1 n k hb hk)
  refine ⟨hG, ?_⟩
  have h2 : ((C (q ^ k) : K[X]) : PowerSeries K) * PowerSeries.monomial k (B k) =
      (R : PowerSeries K) * PowerSeries.monomial k (B k) := by rw [← hmono, ← hG, h]
  have h3 : PowerSeries.monomial k (B k) ≠ 0 := fun h0 => hk (by
    have := congrArg (PowerSeries.coeff k) h0
    rwa [PowerSeries.coeff_monomial_same, map_zero] at this)
  exact (Polynomial.coe_injective K (mul_right_cancel₀ h3 h2)).symm

end QCalculus.PolynomialKernel
