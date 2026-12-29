import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.LinearCombination

/-!
# Recursions for the coefficients of a solution of a `q`-difference equation

Let `F = ∑ c_k ξ^k` be a power series over a commutative ring.

* `rescale_eq_mul_iff`: the equation `F(q ξ) = R(ξ) F(ξ)` with a polynomial `R` of degree at most
  `d` says that `(q^k - r₀) c_k = ∑_{j=1}^d r_j c_{k-j}`. The factor on the left depends on `k`.
* `not_constant_recursion`: a sequence with `(1 - q^k) c_k = r c_{k-1}`, which is the case of
  degree one, satisfies no recursion with constant coefficients, of any depth.
* `weightedPowerSum_recursion`: the numbers `N_k = ∑ w_i r_i^k` do satisfy such a recursion, with
  the coefficients `(-1)^{j-1} e_j(r)`.
* `heat_coeff_mul`: for a sum of `q`-exponentials `∑ w_i e_q(r_i ξ)` the products `(q;q)_k c_k` are
  the numbers `N_k`.

## References
- [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
- [garoufalidis-le-2005] recursions with coefficients in `q` and `q^k`
-/

set_option autoImplicit false

open Finset Polynomial

namespace QOU.QBeta.QDifferenceLadder

variable {R : Type*} [CommRing R]

/-- **A `q`-difference equation is a recursion with coefficients that depend on `k`.** -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem rescale_eq_mul_iff (q : R) (c : ℕ → R) (p : R[X]) :
    PowerSeries.rescale q (PowerSeries.mk c) = (p : PowerSeries R) * PowerSeries.mk c ↔
      ∀ k, (q ^ k - p.coeff 0) * c k = ∑ j ∈ range k, p.coeff (j + 1) * c (k - (j + 1)) := by
  rw [PowerSeries.ext_iff]
  refine forall_congr' fun k => ?_
  rw [PowerSeries.coeff_rescale, PowerSeries.coeff_mul, PowerSeries.coeff_mk,
    Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ']
  simp only [PowerSeries.coeff_mk, Polynomial.coeff_coe, Nat.sub_zero]
  constructor <;> intro h <;> linear_combination h

/-- A polynomial that vanishes at more points than its degree is zero, if the differences of the
points are units. -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem eq_zero_of_unit_differences [Nontrivial R] {p : R[X]} {s : Finset ℕ} {x : ℕ → R}
    (hx : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (x i - x j)) (h0 : ∀ i ∈ s, p.eval (x i) = 0)
    (hd : p.natDegree < s.card) : p = 0 := by
  by_contra hp
  have hdvd : ∏ i ∈ s, (X - C (x i)) ∣ p :=
    Finset.prod_dvd_of_coprime
      (fun i hi j hj hij => isCoprime_X_sub_C_of_isUnit_sub (hx i hi j hj hij))
      fun i hi => dvd_iff_isRoot.mpr (h0 i hi)
  have hm : (∏ i ∈ s, (X - C (x i))).Monic := monic_prod_of_monic _ _ fun i _ => monic_X_sub_C _
  refine hm.not_dvd_of_natDegree_lt hp ?_ hdvd
  rwa [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _, sum_congr rfl
    fun i _ => natDegree_X_sub_C (x i), sum_const, smul_eq_mul, mul_one]

/-- The falling product `∏_{i<j} (1 - u^i x)` as a polynomial in `x`. -/
noncomputable def fall (u : R) (j : ℕ) : R[X] := ∏ i ∈ range j, (1 - C (u ^ i) * X)

/-- The falling product has degree at most the number of its factors. -/
theorem natDegree_fall_le (u : R) (j : ℕ) : (fall u j).natDegree ≤ j := by
  refine (natDegree_prod_le _ _).trans ((sum_le_card_nsmul _ _ 1 fun i _ => ?_).trans (by simp))
  exact (natDegree_sub_le _ _).trans (max_le (by simp) ((natDegree_C_mul_le _ _).trans natDegree_X_le))

/-- Going back `j` steps in the first-order recursion multiplies by a falling product. -/
theorem back_steps (q : Rˣ) (r : R) {c : ℕ → R}
    (hc : ∀ k, (1 - (q : R) ^ (k + 1)) * c (k + 1) = r * c k) (m j : ℕ) :
    r ^ j * c m = (fall (↑q⁻¹ : R) j).eval ((q : R) ^ (m + j)) * c (m + j) := by
  induction j generalizing m with
  | zero => simp [fall]
  | succ j ih =>
    have h1 := ih (m + 1)
    have h2 : (fall (↑q⁻¹ : R) (j + 1)).eval ((q : R) ^ (m + (j + 1))) =
        (fall (↑q⁻¹ : R) j).eval ((q : R) ^ (m + 1 + j)) * (1 - (q : R) ^ (m + 1)) := by
      have h3 : (↑q⁻¹ : R) ^ j * (q : R) ^ (m + (j + 1)) = (q : R) ^ (m + 1) := by
        rw [show m + (j + 1) = j + (m + 1) by omega, pow_add, ← mul_assoc, ← mul_pow, q.inv_mul,
          one_pow, one_mul]
      rw [fall, prod_range_succ, eval_mul, ← fall, show m + 1 + j = m + (j + 1) by omega]
      simp [h3]
    rw [h2, show m + (j + 1) = m + 1 + j by omega]
    linear_combination (1 - (q : R) ^ (m + 1)) * h1 - r ^ j * hc m

/-- **No recursion with constant coefficients.** Let `(1 - q^k) c_k = r c_{k-1}`, where `r` and
all `1 - q^k` with `k ≥ 1` are units. If one `c_k` is a unit, then `c` satisfies no recursion
`c_{k+1} = ∑_{j<d} a_j c_{k-j}` for large `k`, whatever the depth `d` and the constants `a_j`. -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem not_constant_recursion [Nontrivial R] (q : Rˣ) (hq : ∀ k, IsUnit (1 - (q : R) ^ (k + 1)))
    {r : R} (hr : IsUnit r) {c : ℕ → R} (h0 : IsUnit (c 0))
    (hc : ∀ k, (1 - (q : R) ^ (k + 1)) * c (k + 1) = r * c k) (d : ℕ) (a : ℕ → R) (K : ℕ) :
    ¬ ∀ k, K ≤ k → c (k + 1) = ∑ j ∈ range d, a j * c (k - j) := by
  intro hrec
  have hu : ∀ k, IsUnit (c k) := fun k => by
    induction k with
    | zero => exact h0
    | succ k ih => exact isUnit_of_mul_isUnit_right (hc k ▸ hr.mul ih)
  -- the recursion becomes one polynomial identity in `x = q^(k+1)`
  let p : R[X] := C (r ^ d) - ∑ j ∈ range d, C (a j * r ^ (d - (j + 1))) * fall (↑q⁻¹ : R) (j + 1)
  have hp : ∀ k, K + d ≤ k → p.eval ((q : R) ^ (k + 1)) = 0 := fun k hk => by
    refine (hu (k + 1)).mul_left_eq_zero.mp ?_
    have h := hrec k (by omega)
    have h1 : ∀ j ∈ range d, a j * r ^ (d - (j + 1)) *
        (fall (↑q⁻¹ : R) (j + 1)).eval ((q : R) ^ (k + 1)) * c (k + 1) =
          r ^ d * (a j * c (k - j)) := fun j hj => by
      have hj' := mem_range.mp hj
      have h2 := back_steps q r hc (k - j) (j + 1)
      rw [show k - j + (j + 1) = k + 1 by omega] at h2
      have h3 : r ^ d = r ^ (d - (j + 1)) * r ^ (j + 1) := by rw [← pow_add]; congr 1; omega
      rw [h3]
      linear_combination -(a j * r ^ (d - (j + 1))) * h2
    simp only [p, eval_sub, eval_C, eval_finset_sum, eval_mul, sub_mul, sum_mul]
    rw [sum_congr rfl h1, ← mul_sum, ← h, sub_self]
  have hdeg : p.natDegree ≤ d := by
    refine (natDegree_sub_le _ _).trans (max_le ((natDegree_C _).le.trans (Nat.zero_le _)) ?_)
    refine natDegree_sum_le_of_forall_le _ _ fun j hj => ?_
    exact (natDegree_C_mul_le _ _).trans ((natDegree_fall_le _ _).trans (mem_range.mp hj))
  have hz : p = 0 := by
    refine eq_zero_of_unit_differences (s := range (d + 1))
      (x := fun i => (q : R) ^ (K + d + i + 1)) ?_ (fun i _ => hp _ (by omega))
      (by rw [card_range]; omega)
    have key : ∀ i j, i < j →
        IsUnit ((q : R) ^ (K + d + i + 1) - (q : R) ^ (K + d + j + 1)) := fun i j hij => by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hij
      have : (q : R) ^ (K + d + i + 1) - (q : R) ^ (K + d + (i + m + 1) + 1) =
          (q : R) ^ (K + d + i + 1) * (1 - (q : R) ^ (m + 1)) := by ring
      rw [this]
      exact (q.isUnit.pow _).mul (hq m)
    intro i _ j _ hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · simpa using (key j i h).neg
  -- at `x = 1` every falling product with a factor vanishes
  have h1 : p.eval 1 = r ^ d := by
    simp only [p, eval_sub, eval_C, eval_finset_sum, eval_mul]
    rw [sum_eq_zero fun j _ => ?_, sub_zero]
    rw [fall, eval_prod, prod_eq_zero (i := 0) (by simp) (by simp), mul_zero]
  rw [hz, eval_zero] at h1
  exact (hr.pow d).ne_zero h1.symm

/-- **A solution of a `q`-difference equation without such a recursion.** Over every ring in which
the elements `1 - q^k` with `k ≥ 1` are units there is a ladder with the seed `c₂ = -1` whose
series `F` satisfies `F(q ξ) = (1 - ξ) F(ξ)`, and which satisfies no recursion with constant
coefficients, of any depth. -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem exists_ladder_without_recursion [Nontrivial R] (q : Rˣ)
    (hq : ∀ k, IsUnit (1 - (q : R) ^ (k + 1))) :
    ∃ c : ℕ → R, c 2 = -1 ∧
      PowerSeries.rescale (q : R) (PowerSeries.mk c) =
        ((1 - X : R[X]) : PowerSeries R) * PowerSeries.mk c ∧
      ∀ (d : ℕ) (a : ℕ → R) (K : ℕ),
        ¬ ∀ k, K ≤ k → c (k + 1) = ∑ j ∈ range d, a j * c (k - j) := by
  let s : R := -((1 - (q : R) ^ 1) * (1 - (q : R) ^ 2))
  let c : ℕ → R := fun k => s * ∏ i ∈ range k, Ring.inverse (1 - (q : R) ^ (i + 1))
  have hs : IsUnit s := ((hq 0).mul (hq 1)).neg
  have hc : ∀ k, (1 - (q : R) ^ (k + 1)) * c (k + 1) = 1 * c k := fun k => by
    simp only [c, prod_range_succ]
    linear_combination (s * ∏ i ∈ range k, Ring.inverse (1 - (q : R) ^ (i + 1))) *
      Ring.mul_inverse_cancel _ (hq k)
  refine ⟨c, ?_, ?_, not_constant_recursion q hq isUnit_one (by simpa [c] using hs) hc⟩
  · have h1 := Ring.mul_inverse_cancel _ (hq 0)
    have h2 := Ring.mul_inverse_cancel _ (hq 1)
    simp only [c, s, prod_range_succ, prod_range_zero, one_mul]
    simp only [zero_add, one_add_one_eq_two] at h1 h2 ⊢
    linear_combination (-(1 - (q : R) ^ 2) * Ring.inverse (1 - (q : R) ^ 2)) * h1 - h2
  · rw [rescale_eq_mul_iff]
    intro k
    cases k with
    | zero => simp
    | succ k =>
      rw [sum_range_succ', sum_eq_zero fun j _ => by simp [coeff_one, coeff_X]]
      simp only [coeff_sub, coeff_one, coeff_X, zero_add, Nat.add_sub_cancel]
      norm_num
      linear_combination -hc k

/-- The weighted power sums `N_k = ∑ w_i r_i^k`. -/
def weightedPowerSum {ι : Type*} (S : Finset ι) (w r : ι → R) (k : ℕ) : R :=
  ∑ i ∈ S, w i * r i ^ k

/-- **Weighted power sums satisfy a recursion with constant coefficients.** Its depth is the
number `d` of the rates `r_i`, and its coefficients are `(-1)^{j-1} e_j(r)`. -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem weightedPowerSum_recursion {ι : Type*} (S : Finset ι) (w r : ι → R) (k : ℕ)
    (hk : S.card ≤ k + 1) :
    weightedPowerSum S w r (k + 1) =
      ∑ j ∈ range S.card, (-1) ^ j * (S.val.map r).esymm (j + 1) *
        weightedPowerSum S w r (k - j) := by
  have hroot : ∀ i ∈ S, ∑ j ∈ range (S.card + 1),
      (-1) ^ j * (S.val.map r).esymm j * r i ^ (S.card - j) = 0 := fun i hi => by
    have h := congrArg (Polynomial.eval (r i)) (Multiset.prod_X_sub_X_eq_sum_esymm (S.val.map r))
    rw [Multiset.map_map] at h
    have h0 : (∏ l ∈ S, (X - C (r l))).eval (r i) = 0 := by
      rw [eval_prod, prod_eq_zero hi (by simp)]
    rw [show (S.val.map ((fun t => X - C t) ∘ r)).prod = ∏ l ∈ S, (X - C (r l)) from rfl,
      h0, eval_finset_sum] at h
    rw [h]
    simp [mul_assoc]
  have hi : ∀ i ∈ S, w i * r i ^ (k + 1) = ∑ j ∈ range S.card,
      (-1) ^ j * (S.val.map r).esymm (j + 1) * (w i * r i ^ (k - j)) := fun i hiS => by
    have h := hroot i hiS
    rw [sum_range_succ'] at h
    simp only [pow_zero, one_mul, Nat.sub_zero, Multiset.esymm, Multiset.powersetCard_zero_left,
      Multiset.map_singleton, Multiset.prod_zero, Multiset.sum_singleton] at h
    have h2 := congrArg (fun y => w i * r i ^ (k + 1 - S.card) * y) h
    simp only [mul_add, mul_zero, mul_sum] at h2
    have h3 : r i ^ (k + 1) = r i ^ (k + 1 - S.card) * r i ^ S.card := by
      rw [← pow_add]; congr 1; omega
    rw [h3, ← mul_assoc, eq_neg_of_add_eq_zero_right h2, ← sum_neg_distrib]
    refine sum_congr rfl fun j hj => ?_
    have hj' := mem_range.mp hj
    have h4 : r i ^ (k - j) = r i ^ (k + 1 - S.card) * r i ^ (S.card - (j + 1)) := by
      rw [← pow_add]; congr 1; omega
    rw [h4, Multiset.esymm]
    ring
  simp only [weightedPowerSum]
  rw [sum_congr rfl hi, sum_comm]
  simp only [mul_sum]

/-- **The coefficients of a sum of `q`-exponentials.** Let `n k` be the `q`-numbers in use, for
example `n k = 1 - q^k`. Suppose that `n k · e_i(k) = r_i e_i(k-1)` and `e_i(0) = 1`: then `e_i` is
the coefficient sequence of the `q`-exponential of `r_i ξ`. The coefficient `c_k` of
`∑ w_i e_q(r_i ξ)`, times `n 1 ⋯ n k`, is the weighted power sum `N_k`. -/
-- Ref: [leitner2026] conj:q-beta-c-k-recursion-from-habiro-q-difference
theorem heat_coeff_mul {ι : Type*} (S : Finset ι) (w r : ι → R) (n : ℕ → R) (e : ι → ℕ → R)
    (h0 : ∀ i ∈ S, e i 0 = 1)
    (he : ∀ i ∈ S, ∀ k, n (k + 1) * e i (k + 1) = r i * e i k) (k : ℕ) :
    (∏ m ∈ range k, n (m + 1)) * ∑ i ∈ S, w i * e i k = weightedPowerSum S w r k := by
  have h : ∀ i ∈ S, (∏ m ∈ range k, n (m + 1)) * e i k = r i ^ k := fun i hi => by
    induction k with
    | zero => simp [h0 i hi]
    | succ k ih =>
      rw [prod_range_succ, mul_assoc, he i hi k, pow_succ]
      linear_combination r i * ih
  rw [mul_sum, weightedPowerSum]
  exact sum_congr rfl fun i hi => by linear_combination w i * h i hi

/-- **Recursions for a ladder.** (1) A first-order `q`-difference equation is a recursion whose left
side carries `q^k - r₀`. (2) If all `1 - q^k` with `k ≥ 1` are units, there is a ladder with
`c₂ = -1` that solves such an equation of degree one and satisfies no recursion with constant
coefficients. (3) For a finite sum of `q`-exponentials the numbers `N_k = n 1 ⋯ n k · c_k` satisfy a
recursion with the constant coefficients `(-1)^{j-1} e_j(r)`. -/
-- Ref: [leitner2026] prop:ladder-recursion-from-q-difference
theorem ladder_recursions :
    (∀ (q : R) (c : ℕ → R) (p : R[X]),
      PowerSeries.rescale q (PowerSeries.mk c) = (p : PowerSeries R) * PowerSeries.mk c ↔
        ∀ k, (q ^ k - p.coeff 0) * c k = ∑ j ∈ range k, p.coeff (j + 1) * c (k - (j + 1))) ∧
    (∀ [Nontrivial R] (q : Rˣ), (∀ k, IsUnit (1 - (q : R) ^ (k + 1))) →
      ∃ c : ℕ → R, c 2 = -1 ∧
        PowerSeries.rescale (q : R) (PowerSeries.mk c) =
          ((1 - X : R[X]) : PowerSeries R) * PowerSeries.mk c ∧
        ∀ (d : ℕ) (a : ℕ → R) (K : ℕ),
          ¬ ∀ k, K ≤ k → c (k + 1) = ∑ j ∈ range d, a j * c (k - j)) ∧
    ∀ {ι : Type*} (S : Finset ι) (w r : ι → R) (n : ℕ → R) (e : ι → ℕ → R),
      (∀ i ∈ S, e i 0 = 1) → (∀ i ∈ S, ∀ k, n (k + 1) * e i (k + 1) = r i * e i k) →
      ∀ N : ℕ → R, (∀ k, N k = (∏ m ∈ range k, n (m + 1)) * ∑ i ∈ S, w i * e i k) →
        ∀ k, S.card ≤ k + 1 →
          N (k + 1) = ∑ j ∈ range S.card, (-1) ^ j * (S.val.map r).esymm (j + 1) * N (k - j) :=
  ⟨rescale_eq_mul_iff, fun q hq => exists_ladder_without_recursion q hq,
    fun S w r n e h0 he N hN k hk => by
      simp only [hN, heat_coeff_mul S w r n e h0 he]
      exact weightedPowerSum_recursion S w r k hk⟩

end QOU.QBeta.QDifferenceLadder
