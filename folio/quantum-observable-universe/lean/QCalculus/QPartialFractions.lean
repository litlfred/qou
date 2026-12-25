import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Tactic.LinearCombination
import QOU.Core.QGammaTower
import QOU.Core.QPochhammerThetaTerm
import MathlibExt.LagrangeCoeffSum

/-!
# QCalculus.QPartialFractions — finite partial fractions in `q`-Pochhammer form

The algebra behind the connection formula of the basic hypergeometric series `_rφ_{r−1}`:

* `prod_div_prod_eq`: partial fractions of a quotient of two products of the same number of
  linear factors, by Lagrange interpolation;
* `residue_eq`: for the quotient `∏ᵢ (bᵢx; q)_N / (aᵢx; q)_N`, the residue at `x = (a_j q^m)⁻¹` is a
  power of `∏ᵢ bᵢ/aᵢ` times finite `q`-Pochhammer symbols;
* `finite_partialFractions`: the resulting identity for every `N`.

The limit `N → ∞` is in `QOU/Transcendental/QCalculus/GaroufalidisWheelerHypergeometricConnection`.
`prod_div_prod_eqR` is the partial-fraction identity over any commutative ring in which the poles
`a i`, their pairwise differences and the denominators are units (`Ring.inverse` for division;
few-roots lemma `LagrangeCoeffSum.eq_zero_of_eval_eq_zero_of_isUnit_sub`). The field form
`prod_div_prod_eq` is its corollary. The `q`-Pochhammer part below is still stated over a field.
-/

set_option autoImplicit false

namespace QOU.QCalculus.QPartialFractions

open Finset Polynomial
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)

section RingCore

variable {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]

local notation "ri" => Ring.inverse

private theorem ri_eq {a b : R} (h : a * b = 1) : ri a = b :=
  Ring.inverse_unit ⟨a, b, h, by rw [mul_comm]; exact h⟩

omit [DecidableEq ι] in
/-- Ring form of `degree_diff_lt`: the numerator minus its leading constant times the denominator
has degree less than the number of factors, when every `a i` is a unit. -/
theorem degree_diff_ltR (a b : ι → R) (ha : ∀ i, IsUnit (a i)) :
    (∏ i, (1 - C (b i) * X) - C (∏ i, b i * ri (a i)) * ∏ i, (1 - C (a i) * X) : R[X]).degree <
      ((univ : Finset ι).card : WithBot ℕ) := by
  have hd : ∀ c : ι → R, ∀ i ∈ (univ : Finset ι), (1 - C (c i) * X : R[X]).natDegree ≤ 1 := by
    intro c i _; compute_degree
  have hn : ∀ c : ι → R, (∏ i, (1 - C (c i) * X) : R[X]).natDegree ≤ (univ : Finset ι).card := by
    intro c
    refine (natDegree_prod_le _ _).trans ?_
    exact (sum_le_sum (hd c)).trans (by simp)
  have hc : ∀ c : ι → R, (∏ i, (1 - C (c i) * X) : R[X]).coeff (univ : Finset ι).card = ∏ i, -c i := by
    intro c
    have := coeff_prod_of_natDegree_le (univ : Finset ι) (fun i => (1 - C (c i) * X : R[X])) 1 (hd c)
    rw [mul_one] at this
    rw [this]
    refine prod_congr rfl fun i _ => ?_
    simp [coeff_one]
  refine (degree_lt_iff_coeff_zero _ _).2 fun m hm => ?_
  rcases hm.eq_or_lt with h | h
  · rw [← h, coeff_sub, coeff_C_mul, hc, hc, ← prod_mul_distrib, sub_eq_zero]
    refine prod_congr rfl fun i _ => ?_
    have e := Ring.inverse_mul_cancel (a i) (ha i)
    linear_combination (b i) * e
  · rw [coeff_sub, coeff_C_mul, coeff_eq_zero_of_natDegree_lt ((hn b).trans_lt h),
      coeff_eq_zero_of_natDegree_lt ((hn a).trans_lt h), mul_zero, sub_zero]

/-- **Partial fractions over a commutative ring.** If the poles `a i`, their pairwise differences
and the denominators `1 − a i x` are units, the quotient of two products of the same number of
linear factors splits into its constant and its simple poles. -/
theorem prod_div_prod_eqR (a b : ι → R) (ha : ∀ i, IsUnit (a i))
    (hd : ∀ i j, i ≠ j → IsUnit (a i - a j)) {x : R} (hx : ∀ i, IsUnit (1 - a i * x)) :
    ∏ i, (1 - b i * x) * ri (1 - a i * x) = ∏ i, b i * ri (a i) +
      ∑ j, (∏ i, (1 - b i * ri (a j))) * ri (∏ i ∈ univ.erase j, (1 - a i * ri (a j))) *
        ri (1 - a j * x) := by
  -- the residues
  set r : ι → R := fun j =>
    (∏ i, (1 - b i * ri (a j))) * ri (∏ i ∈ univ.erase j, (1 - a i * ri (a j))) with hr
  set c : R := ∏ i, b i * ri (a i) with hc
  have e : ∀ i, a i * ri (a i) = 1 := fun i => Ring.mul_inverse_cancel _ (ha i)
  -- `1 − a i · a_j⁻¹ = (a j − a i) · a_j⁻¹` is a unit for `i ≠ j`
  have hfac : ∀ i j, i ≠ j → IsUnit (1 - a i * ri (a j)) := by
    intro i j hij
    have : 1 - a i * ri (a j) = (a j - a i) * ri (a j) := by linear_combination -(e j)
    rw [this]
    exact (hd j i (Ne.symm hij)).mul (ha j).ringInverse
  have hQ : ∀ j, IsUnit (∏ i ∈ univ.erase j, (1 - a i * ri (a j))) := fun j =>
    Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one
      fun i hi => hfac i j (mem_erase.1 hi).1
  -- the polynomial that should vanish
  set P : R[X] := ∏ i, (1 - C (b i) * X) - C c * ∏ i, (1 - C (a i) * X) -
    ∑ j, C (r j) * ∏ i ∈ univ.erase j, (1 - C (a i) * X) with hP
  have ev : ∀ (c' : ι → R) (s : Finset ι) (y : R),
      eval y (∏ i ∈ s, (1 - C (c' i) * X) : R[X]) = ∏ i ∈ s, (1 - c' i * y) := by
    intro c' s y; rw [eval_prod]; simp
  have hP0 : P = 0 := by
    refine LagrangeCoeffSum.eq_zero_of_eval_eq_zero_of_isUnit_sub (s := univ)
      (v := fun k => ri (a k)) ?_ ?_ ?_
    · intro k _ l _ hkl
      have : ri (a k) - ri (a l) = (a l - a k) * ri (a k) * ri (a l) := by
        linear_combination (-ri (a k)) * e l + ri (a l) * e k
      rw [this]
      exact ((hd l k (Ne.symm hkl)).mul (ha k).ringInverse).mul (ha l).ringInverse
    · -- degree
      have h1 := degree_diff_ltR a b ha
      have h2 : (∑ j, C (r j) * ∏ i ∈ univ.erase j, (1 - C (a i) * X) : R[X]).degree <
          ((univ : Finset ι).card : WithBot ℕ) := by
        refine lt_of_le_of_lt (degree_sum_le _ _) ?_
        rcases Nat.eq_zero_or_pos (univ : Finset ι).card with h0 | hpos
        · have hu := Finset.card_eq_zero.1 h0
          rw [hu]; simp
        refine (Finset.sup_lt_iff (WithBot.bot_lt_coe _)).2 fun j _ => ?_
        refine lt_of_le_of_lt (degree_mul_le _ _) ?_
        refine lt_of_le_of_lt (add_le_add degree_C_le (degree_prod_le _ _)) ?_
        have hle : ∑ i ∈ univ.erase j, (1 - C (a i) * X : R[X]).degree ≤
            ((univ.erase j).card : WithBot ℕ) := by
          refine (Finset.sum_le_sum fun i _ => (?_ : (1 - C (a i) * X : R[X]).degree ≤ 1)).trans ?_
          · compute_degree
          · simp
        rw [card_erase_of_mem (mem_univ j)] at hle
        refine lt_of_le_of_lt (add_le_add_left hle 0) ?_
        rw [zero_add]
        exact_mod_cast Nat.sub_lt hpos one_pos
      exact lt_of_le_of_lt (degree_sub_le _ _) (max_lt h1 h2)
    · -- roots at the nodes `a_k⁻¹`
      intro k _
      have hz : ∀ s : Finset ι, k ∈ s → ∏ i ∈ s, (1 - a i * ri (a k)) = 0 := fun s hs =>
        prod_eq_zero hs (by rw [e k, sub_self])
      simp only [hP, eval_sub, eval_mul, eval_C, eval_finset_sum, ev]
      rw [hz univ (mem_univ k), mul_zero, sub_zero,
        Finset.sum_eq_single k (fun j _ hjk => by rw [hz _ (mem_erase.2 ⟨Ne.symm hjk, mem_univ k⟩),
          mul_zero]) (fun h => absurd (mem_univ k) h)]
      simp only [hr]
      rw [mul_assoc, Ring.inverse_mul_cancel _ (hQ k), mul_one, sub_self]
  -- evaluate at `x` and divide by the denominator
  have hx' := congrArg (eval x) hP0
  simp only [hP, eval_sub, eval_mul, eval_C, eval_finset_sum, ev, eval_zero] at hx'
  have hD : ri (∏ i, (1 - a i * x)) = ∏ i, ri (1 - a i * x) :=
    ri_eq (by rw [← prod_mul_distrib]; exact prod_eq_one fun i _ => Ring.mul_inverse_cancel _ (hx i))
  have hsplit : ∀ j, (∏ i ∈ univ.erase j, (1 - a i * x)) * ∏ i, ri (1 - a i * x) =
      ri (1 - a j * x) := by
    intro j
    rw [← mul_prod_erase univ (fun i => ri (1 - a i * x)) (mem_univ j), mul_left_comm,
      ← prod_mul_distrib, prod_eq_one fun i _ => Ring.mul_inverse_cancel _ (hx i), mul_one]
  have hDu : (∏ i, (1 - a i * x)) * ∏ i, ri (1 - a i * x) = 1 := by
    rw [← prod_mul_distrib]; exact prod_eq_one fun i _ => Ring.mul_inverse_cancel _ (hx i)
  rw [prod_mul_distrib, ← hD]
  rw [hD]
  have key : ∏ i, (1 - b i * x) =
      c * ∏ i, (1 - a i * x) + ∑ j, r j * ∏ i ∈ univ.erase j, (1 - a i * x) := by
    linear_combination hx'
  rw [key, add_mul, sum_mul, mul_assoc, hDu, mul_one]
  congr 1
  refine sum_congr rfl fun j _ => ?_
  rw [mul_assoc, hsplit]

end RingCore

variable {K ι : Type*} [Field K] [Fintype ι] [DecidableEq ι] {n : ℕ}

omit [DecidableEq ι] in
/-- The numerator minus its leading constant times the denominator has degree less than the number of factors. -/
theorem degree_diff_lt (a b : ι → K) (ha : ∀ i, a i ≠ 0) :
    (∏ i, (1 - C (b i) * X) - C (∏ i, b i / a i) * ∏ i, (1 - C (a i) * X) : K[X]).degree <
      ((univ : Finset ι).card : WithBot ℕ) := by
  have hd : ∀ c : ι → K, ∀ i ∈ (univ : Finset ι), (1 - C (c i) * X : K[X]).natDegree ≤ 1 := by
    intro c i _; compute_degree
  have hn : ∀ c : ι → K, (∏ i, (1 - C (c i) * X) : K[X]).natDegree ≤ (univ : Finset ι).card := by
    intro c
    refine (natDegree_prod_le _ _).trans ?_
    exact (sum_le_sum (hd c)).trans (by simp)
  have hc : ∀ c : ι → K, (∏ i, (1 - C (c i) * X) : K[X]).coeff (univ : Finset ι).card = ∏ i, -c i := by
    intro c
    have := coeff_prod_of_natDegree_le (univ : Finset ι) (fun i => (1 - C (c i) * X : K[X])) 1 (hd c)
    rw [mul_one] at this
    rw [this]
    refine prod_congr rfl fun i _ => ?_
    simp [coeff_one]
  refine (degree_lt_iff_coeff_zero _ _).2 fun m hm => ?_
  rcases hm.eq_or_lt with h | h
  · rw [← h, coeff_sub, coeff_C_mul, hc, hc, ← prod_mul_distrib, sub_eq_zero]
    exact prod_congr rfl fun i _ => by rw [mul_neg, div_mul_cancel₀ _ (ha i)]
  · rw [coeff_sub, coeff_C_mul, coeff_eq_zero_of_natDegree_lt ((hn b).trans_lt h),
      coeff_eq_zero_of_natDegree_lt ((hn a).trans_lt h), mul_zero, sub_zero]

/-- Partial fractions of a quotient of two products of the same number of linear factors
(field form of `prod_div_prod_eqR`). -/
theorem prod_div_prod_eq (a b : ι → K) (ha : ∀ i, a i ≠ 0) (hinj : Function.Injective a)
    {x : K} (hx : ∀ i, 1 - a i * x ≠ 0) :
    ∏ i, (1 - b i * x) / (1 - a i * x) = ∏ i, b i / a i +
      ∑ j, ((∏ i, (1 - b i / a j)) / ∏ i ∈ univ.erase j, (1 - a i / a j)) / (1 - a j * x) := by
  have h := prod_div_prod_eqR a b (fun i => isUnit_iff_ne_zero.mpr (ha i))
    (fun i j hij => isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr fun e => hij (hinj e)))
    (x := x) (fun i => isUnit_iff_ne_zero.mpr (hx i))
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using h

/-- `q · q² ⋯ q^m` -/
def powProd (q : K) (m : ℕ) : K := ∏ s ∈ range m, q ^ (s + 1)

/-- The product `q · q² ⋯ q^m` is nonzero. -/
theorem powProd_ne_zero {q : K} (hq : q ≠ 0) (m : ℕ) : powProd q m ≠ 0 :=
  prod_ne_zero_iff.2 fun _ _ => pow_ne_zero _ hq

/-- The product of the factors `1 − y q^{l−m}`, `l < m`, as a finite `q`-Pochhammer symbol. -/
theorem head_prod {q : K} (hq : q ≠ 0) {y : K} (hy : y ≠ 0) (m : ℕ) :
    ∏ l ∈ range m, (1 - y * q ^ l / q ^ m) = (-y) ^ m / powProd q m * cPoch q (q / y) m := by
  rw [← prod_range_reflect]
  have : (-y) ^ m / powProd q m = ∏ s ∈ range m, (-y / q ^ (s + 1)) := by
    rw [prod_div_distrib, prod_const, card_range, powProd]
  rw [this, cPoch, ← prod_mul_distrib]
  refine prod_congr rfl fun s hs => ?_
  have hs' := mem_range.1 hs
  have h1 : q ^ m = q ^ (m - 1 - s) * q ^ (s + 1) := by rw [← pow_add]; congr 1; omega
  have h2 := pow_ne_zero (m - 1 - s) hq
  have h3 := pow_ne_zero (s + 1) hq
  have e0 : y * q ^ (m - 1 - s) / q ^ m = y / q ^ (s + 1) := by
    rw [h1, mul_comm y, mul_div_mul_left _ _ h2]
  have e1 : y / q ^ (s + 1) * (q / y * q ^ s) = 1 := by
    rw [div_mul_eq_mul_div, div_eq_one_iff_eq h3, ← mul_assoc, mul_div_cancel₀ q hy, pow_succ']
  rw [e0, neg_div]; linear_combination -e1

/-- `∏_{l<N} (1 − y q^{l−m})` for `m ≤ N`. -/
theorem shifted_prod {q : K} (hq : q ≠ 0) {y : K} (hy : y ≠ 0) {m N : ℕ} (h : m ≤ N) :
    ∏ l ∈ range N, (1 - y * q ^ l / q ^ m) =
      (-y) ^ m / powProd q m * cPoch q (q / y) m * cPoch q y (N - m) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [prod_range_add, head_prod hq hy, Nat.add_sub_cancel_left, cPoch, cPoch]
  congr 1
  refine prod_congr rfl fun l _ => ?_
  rw [pow_add, mul_left_comm, mul_div_cancel_left₀ _ (pow_ne_zero m hq)]

/-- The product `∏_{l<N, l≠m} (1 − q^{l−m})` as two finite `q`-Pochhammer symbols. -/
theorem shifted_prod_erase {q : K} (hq : q ≠ 0) {m N : ℕ} (h : m < N) :
    ∏ l ∈ (range N).erase m, (1 - q ^ l / q ^ m) =
      (-1) ^ m / powProd q m * cPoch q q m * cPoch q q (N - m - 1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
  have e : (range (m + k + 1)).erase m = range m ∪ (range k).image (fun l => m + 1 + l) := by
    ext x; simp only [mem_erase, mem_range, mem_union, mem_image]
    constructor
    · rintro ⟨h1, h2⟩
      rcases lt_or_gt_of_ne h1 with h3 | h3
      · exact Or.inl h3
      · exact Or.inr ⟨x - (m + 1), by omega, by omega⟩
    · rintro (h1 | ⟨l, h1, rfl⟩) <;> omega
  have hd : Disjoint (range m) ((range k).image (fun l => m + 1 + l)) := by
    rw [disjoint_left]; intro x h1 h2
    obtain ⟨l, _, rfl⟩ := mem_image.1 h2
    have := mem_range.1 h1; omega
  rw [e, prod_union hd, prod_image (fun x _ y _ h => by simpa using h)]
  have h1 := head_prod hq (one_ne_zero (α := K)) m
  simp only [one_mul, div_one] at h1
  rw [h1, show m + k + 1 - m - 1 = k by omega]
  congr 1
  refine prod_congr rfl fun l _ => ?_
  rw [show m + 1 + l = m + (l + 1) by ring, pow_add, mul_div_cancel_left₀ _ (pow_ne_zero m hq), pow_succ']

/-- the residue of the finite quotient at the pole `(j, m)`, as a power times bounded factors -/
theorem residue_eq {q : K} (hq : q ≠ 0) (a b : ι → K) (ha : ∀ i, a i ≠ 0) (hb : ∀ i, b i ≠ 0)
    (j : ι) {m N : ℕ} (h : m < N) :
    (∏ i, ∏ l ∈ range N, (1 - b i / a j * q ^ l / q ^ m)) /
      ((∏ i ∈ univ.erase j, ∏ l ∈ range N, (1 - a i / a j * q ^ l / q ^ m)) *
        ∏ l ∈ (range N).erase m, (1 - q ^ l / q ^ m)) =
      (∏ i, b i / a i) ^ m * ((∏ i, cPoch q (q * a j / b i) m) / ∏ i, cPoch q (q * a j / a i) m) *
        ((∏ i, cPoch q (b i / a j) (N - m)) /
          ((∏ i ∈ univ.erase j, cPoch q (a i / a j) (N - m)) * cPoch q q (N - m - 1))) := by
  have hw := powProd_ne_zero hq m
  have h1 : ∀ i, ∏ l ∈ range N, (1 - b i / a j * q ^ l / q ^ m) =
      (-(b i / a j)) ^ m / powProd q m * cPoch q (q * a j / b i) m * cPoch q (b i / a j) (N - m) := by
    intro i; rw [shifted_prod hq (div_ne_zero (hb i) (ha j)) h.le, div_div_eq_mul_div]
  have h2 : ∀ i, ∏ l ∈ range N, (1 - a i / a j * q ^ l / q ^ m) =
      (-(a i / a j)) ^ m / powProd q m * cPoch q (q * a j / a i) m * cPoch q (a i / a j) (N - m) := by
    intro i; rw [shifted_prod hq (div_ne_zero (ha i) (ha j)) h.le, div_div_eq_mul_div]
  have h3 : (-1 : K) ^ m / powProd q m * cPoch q q m =
      (-(a j / a j)) ^ m / powProd q m * cPoch q (q * a j / a j) m := by
    rw [div_self (ha j), mul_div_cancel_right₀ _ (ha j)]
  rw [prod_congr rfl fun i _ => h1 i, prod_congr rfl fun i _ => h2 i, shifted_prod_erase hq h, h3]
  simp only [prod_mul_distrib]
  rw [← mul_prod_erase univ (fun i => cPoch q (q * a j / a i) m) (mem_univ j)]
  have e1 : (∏ i, (-(b i / a j)) ^ m / powProd q m) =
      (∏ i, b i / a i) ^ m * ∏ i, (-(a i / a j)) ^ m / powProd q m := by
    rw [← prod_pow, ← prod_mul_distrib]
    refine prod_congr rfl fun i _ => ?_
    rw [← mul_div_assoc, ← mul_pow]; congr 2
    rw [mul_neg, div_mul_div_cancel₀ (ha i)]
  have hz : ∏ i, (-(a i / a j)) ^ m / powProd q m ≠ 0 := prod_ne_zero_iff.2 fun i _ =>
    div_ne_zero (pow_ne_zero _ (neg_ne_zero.2 (div_ne_zero (ha i) (ha j)))) hw
  rw [e1]
  rw [← mul_prod_erase univ (fun i => (-(a i / a j)) ^ m / powProd q m) (mem_univ j)] at hz ⊢
  generalize (-(a j / a j)) ^ m / powProd q m = A at hz ⊢
  generalize ∏ i ∈ univ.erase j, (-(a i / a j)) ^ m / powProd q m = B at hz ⊢
  generalize cPoch q (q * a j / a j) m = c1
  generalize ∏ i ∈ univ.erase j, cPoch q (q * a j / a i) m = c2
  rw [show ∀ r c d e f g k l : K, r * (A * B) * c * d / (B * c2 * f * (A * c1 * k)) =
    (A * B) * (r * c * d) / ((A * B) * (c2 * f * (c1 * k))) from fun r c d e f g k l => by congr 1 <;> ring,
    mul_div_mul_left _ _ hz]
  simp only [div_eq_mul_inv, mul_inv]; ring
  all_goals exact 0

/-- A product without one index, written with a conditional. -/
theorem prod_erase_ite {α M : Type*} [CommMonoid M] [DecidableEq α] (s : Finset α) (a : α) (g : α → M) :
    ∏ x ∈ s.erase a, g x = ∏ x ∈ s, if x = a then 1 else g x := by
  rw [← prod_erase s (f := fun x => if x = a then 1 else g x) (a := a) (if_pos rfl)]
  exact prod_congr rfl fun x hx => by rw [if_neg (mem_erase.1 hx).1]

/-- finite partial fractions in the `q`-Pochhammer form -/
theorem finite_partialFractions {q : K} (hq : q ≠ 0) (a b : ι → K) (ha : ∀ i, a i ≠ 0)
    (hb : ∀ i, b i ≠ 0) (hinj : ∀ i j (n m : ℕ), a i * q ^ n = a j * q ^ m → i = j ∧ n = m) (N : ℕ) {x : K}
    (hx : ∀ i (m : ℕ), 1 - a i * q ^ m * x ≠ 0) :
    ∏ i, cPoch q (b i * x) N / cPoch q (a i * x) N = (∏ i, b i / a i) ^ N +
      ∑ j, ∑ m ∈ range N, (∏ i, b i / a i) ^ m *
        ((∏ i, cPoch q (q * a j / b i) m) / ∏ i, cPoch q (q * a j / a i) m) *
        ((∏ i, cPoch q (b i / a j) (N - m)) /
          ((∏ i ∈ univ.erase j, cPoch q (a i / a j) (N - m)) * cPoch q q (N - m - 1))) /
        (1 - a j * q ^ m * x) := by
  have h := prod_div_prod_eq (ι := ι × Fin N) (fun p => a p.1 * q ^ (p.2 : ℕ)) (fun p => b p.1 * q ^ (p.2 : ℕ))
    (fun p => mul_ne_zero (ha _) (pow_ne_zero _ hq))
    (fun p p' e => by
      obtain ⟨h1, h2⟩ := hinj _ _ _ _ e
      exact Prod.ext h1 (Fin.ext h2)) (x := x) (fun p => hx _ _)
  rw [Fintype.prod_prod_type, Fintype.prod_prod_type, Fintype.sum_prod_type] at h
  have e1 : ∏ i, cPoch q (b i * x) N / cPoch q (a i * x) N =
      ∏ i, ∏ l : Fin N, (1 - b i * q ^ (l : ℕ) * x) / (1 - a i * q ^ (l : ℕ) * x) := by
    refine prod_congr rfl fun i _ => ?_
    rw [Fin.prod_univ_eq_prod_range (fun l => (1 - b i * q ^ l * x) / (1 - a i * q ^ l * x)) N, prod_div_distrib]
    unfold cPoch
    congr 1 <;> exact prod_congr rfl fun l _ => by ring
  have e2 : ∏ i, ∏ l : Fin N, b i * q ^ (l : ℕ) / (a i * q ^ (l : ℕ)) = (∏ i, b i / a i) ^ N := by
    rw [← prod_pow]
    refine prod_congr rfl fun i _ => ?_
    rw [prod_congr rfl fun (l : Fin N) _ => mul_div_mul_right (b i) (a i) (pow_ne_zero (l : ℕ) hq), prod_const,
      card_univ, Fintype.card_fin]
  rw [e1, h, e2]
  congr 1
  refine sum_congr rfl fun j _ => ?_
  rw [← Fin.sum_univ_eq_sum_range]
  refine sum_congr rfl fun m _ => ?_
  congr 1
  rw [← residue_eq hq a b ha hb j m.2]
  have t1 : ∀ (c : ι → K) i (l : ℕ), 1 - c i * q ^ l / (a j * q ^ (m : ℕ)) = 1 - c i / a j * q ^ l / q ^ (m : ℕ) := by
    intro c i l; congr 1; rw [div_mul_eq_mul_div, div_div]
  congr 1
  · rw [Fintype.prod_prod_type]
    refine prod_congr rfl fun i _ => ?_
    rw [← Fin.prod_univ_eq_prod_range (fun l => 1 - b i / a j * q ^ l / q ^ (m : ℕ)) N]
    exact prod_congr rfl fun l _ => t1 b i l
  · rw [prod_erase_ite, Fintype.prod_prod_type, ← mul_prod_erase univ _ (mem_univ j), mul_comm]
    congr 1
    · refine prod_congr rfl fun i hi => ?_
      rw [← Fin.prod_univ_eq_prod_range (fun l => 1 - a i / a j * q ^ l / q ^ (m : ℕ)) N]
      refine prod_congr rfl fun l _ => ?_
      rw [if_neg (fun e => (mem_erase.1 hi).1 (congrArg Prod.fst e))]; exact t1 a i l
    · rw [prod_erase_ite, ← Fin.prod_univ_eq_prod_range (fun l => if l = (m : ℕ) then 1 else 1 - q ^ l / q ^ (m : ℕ)) N]
      refine prod_congr rfl fun l _ => ?_
      have : ((j, l) = (j, m)) ↔ ((l : ℕ) = (m : ℕ)) := by
        rw [Prod.mk.injEq, Fin.ext_iff]; simp
      simp only [this]
      split_ifs
      · rfl
      · rw [t1, div_self (ha j), one_mul]

/-- A finite `q`-Pochhammer symbol with nonzero factors is nonzero. -/
theorem cPoch_ne_zero {q y : K} (h : ∀ n : ℕ, 1 - y * q ^ n ≠ 0) (N : ℕ) : cPoch q y N ≠ 0 :=
  prod_ne_zero_iff.2 fun n _ => h n

/-- the terms of the solutions at `t = ∞`, without the power of the argument -/
def coeffAtInfinity (q : K) (a b : ι → K) (j : ι) (m : ℕ) : K :=
  (∏ i, cPoch q (q * a j / b i) m) / ∏ i, cPoch q (q * a j / a i) m

/-- the finite residue factor -/
def residueFin (q : K) (a b : ι → K) (j : ι) (k : ℕ) : K :=
  (∏ i, cPoch q (b i / a j) k) / ((∏ i ∈ univ.erase j, cPoch q (a i / a j) k) * cPoch q q (k - 1))

/-- the coefficients of `θ` -/
def thetaCoeff (q : K) (i : ℤ) : K := (-1) ^ i * q ^ tri i

/-- The recursion `θ_{i−1} = −q^{−i} θ_i` of the theta coefficients. -/
theorem thetaCoeff_sub_one {q : K} (hq0 : q ≠ 0) (i : ℤ) : thetaCoeff q (i - 1) = -(q ^ (-i) * thetaCoeff q i) := by
  unfold thetaCoeff
  rw [tri_sub_one, sub_eq_add_neg (tri i), zpow_add₀ hq0, zpow_sub_one₀ (by norm_num)]
  norm_num; ring

/-- A product over `Fin (n+1)` without the index `l`, indexed by `Fin n`. -/
theorem prod_erase_succAbove {M : Type*} [CommMonoid M] (l : Fin (n + 1)) (g : Fin (n + 1) → M) :
    ∏ i ∈ univ.erase l, g i = ∏ i : Fin n, g (l.succAbove i) := by
  rw [prod_erase_ite, Fin.prod_univ_succAbove _ l, if_pos rfl, one_mul]
  exact prod_congr rfl fun i _ => if_neg (Fin.succAbove_ne l i)

/-- The coefficients at `t = ∞` do not change when all parameters are scaled by `q/c`. -/
theorem coeffAtInfinity_scale {q c : K} (hc : c ≠ 0) {ι : Type*} [Fintype ι] [DecidableEq ι] (A B : ι → K) (l : ι) :
    coeffAtInfinity q (fun i => q * A i / c) (fun i => q * B i / c) l = coeffAtInfinity q A B l ∨ q = 0 := by
  by_cases hq : q = 0
  · exact Or.inr hq
  refine Or.inl ?_
  funext m
  unfold coeffAtInfinity
  have h : ∀ D : ι → K, ∀ i, q * (q * A l / c) / (q * D i / c) = q * A l / D i := by
    intro D i
    rw [← mul_div_assoc, div_div_div_cancel_right₀ hc, mul_div_mul_left _ _ hq]
  simp only [h]

/-- A ratio of two parameters does not change when both are scaled by `q/c`. -/
theorem ratio_scale {q c : K} (hq : q ≠ 0) (hc : c ≠ 0) (x y : K) : (q * x / c) / (q * y / c) = x / y := by
  rw [div_div_div_cancel_right₀ hc, mul_div_mul_left _ _ hq]

end QOU.QCalculus.QPartialFractions
