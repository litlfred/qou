import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Data.Nat.Choose.Sum

/-!
# Counting an exact chain: the rank is at most the degree

Let `a t` be the sizes of the parts of a graded ring and `p j` the ranks of the terms of an exact chain
of length `k` that starts with `p 0 = 1`. Exactness in each degree gives the recursion

  `∑_{i + j = t} (-1)^i p i * a j = 0` for `t ≥ 1`, and `= 1` for `t = 0`.

* `rank_le_degree`: if `a` is bounded by a power of `t`, then `p 1 ≤ k`.
* `ranks_of_eq`: if moreover `p 1 = k`, then `p j = k.choose j` for every `j`.
* `sizes_of_eq`: and the ring has the size of the polynomial ring in `k` letters.
* `rank_eq_of_degree_two`, `rank_eq_of_degree_three`: for `k = 2` and `k = 3`, if `p k = 1`,
  then `p 1 = k`.

`MathlibExt.ExactChain` gets the recursion from an exact chain.
-/

set_option autoImplicit false

namespace MathlibExt.RegularRank

open Polynomial Finset

/-- The recursion that an exact chain of length `k` with ranks `p` gives for the sizes `a`. -/
structure Recursion (k : ℕ) (p a : ℕ → ℕ) : Prop where
  zero : p 0 = 1
  length : ∀ j, k < j → p j = 0
  count : ∀ t, ∑ x ∈ antidiagonal t, ((-1 : ℤ) ^ x.1 * p x.1) * a x.2 = if t = 0 then 1 else 0

/-- **Continuum**: the sizes are bounded by a power of the degree. -/
def PolynomialGrowth (a : ℕ → ℕ) : Prop := ∃ C d : ℕ, ∀ t, a t ≤ C * (t + 1) ^ d

/-- The characteristic polynomial of the recursion. -/
noncomputable def char (k : ℕ) (p : ℕ → ℕ) : ℂ[X] :=
  ∑ j ∈ range (k + 1), C ((-1 : ℂ) ^ j * p j) * X ^ (k - j)

variable {k : ℕ} {p a : ℕ → ℕ}

theorem coeff_char {i : ℕ} (hi : i ≤ k) : (char k p).coeff (k - i) = (-1 : ℂ) ^ i * p i := by
  unfold char
  rw [finsetSum_coeff, Finset.sum_eq_single i]
  · rw [coeff_C_mul, coeff_X_pow, ite_eq_left rfl, mul_one]
  · intro j hj hne
    rw [coeff_C_mul, coeff_X_pow, ite_eq_right (by have := mem_range.1 hj; omega), mul_zero]
  · intro h; exact absurd (mem_range.2 (by omega)) h

theorem natDegree_char_le : (char k p).natDegree ≤ k := by
  unfold char
  refine natDegree_sum_le_of_forall_le _ _ fun j _ => ?_
  exact (natDegree_C_mul_X_pow_le _ _).trans (Nat.sub_le _ _)

theorem monic_char (h : Recursion k p a) : (char k p).Monic :=
  monic_of_natDegree_le_of_coeff_eq_one k natDegree_char_le
    (by simpa [h.zero] using coeff_char (k := k) (p := p) (Nat.zero_le k))

theorem natDegree_char (h : Recursion k p a) : (char k p).natDegree = k :=
  natDegree_eq_of_le_of_coeff_ne_zero natDegree_char_le
    (by have := coeff_char (k := k) (p := p) (Nat.zero_le k)
        rw [Nat.sub_zero] at this; rw [this]; simp [h.zero])

/-- A power of a number bigger than one outgrows every polynomial. -/
theorem exists_growth_lt (B : ℝ) (d : ℕ) {r : ℝ} (hr : 1 < r) : ∃ t : ℕ, B * ((t : ℝ) + 1) ^ d < r ^ t := by
  have lim := ((tendsto_pow_const_div_const_pow_of_one_lt d hr).const_mul (B * r)).comp
    (Filter.tendsto_add_atTop_nat 1)
  rw [mul_zero] at lim
  obtain ⟨t, ht⟩ := (lim.eventually (gt_mem_nhds one_pos)).exists
  have h0 : 0 < r := one_pos.trans hr
  refine ⟨t, ?_⟩
  simp only [Function.comp_apply] at ht
  rw [mul_div_assoc', div_lt_one (pow_pos h0 _), pow_succ, mul_right_comm] at ht
  exact_mod_cast lt_of_mul_lt_mul_right ht h0.le

/-- The values of the characteristic polynomial at `z`, one coefficient at a time (Horner). -/
noncomputable def horner (p : ℕ → ℕ) (z : ℂ) (i : ℕ) : ℂ :=
  ∑ j ∈ range (i + 1), ((-1 : ℂ) ^ j * p j) * z ^ (i - j)

theorem horner_succ (p : ℕ → ℕ) (z : ℂ) (i : ℕ) :
    horner p z (i + 1) = z * horner p z i + (-1) ^ (i + 1) * p (i + 1) := by
  unfold horner
  rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, mul_one, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Nat.succ_sub (Nat.lt_succ_iff.1 (mem_range.1 hj)), pow_succ]; ring

/-- At a root the partial values vanish from the degree on. -/
theorem horner_eq_zero (h : Recursion k p a) {z : ℂ} (hz : (char k p).IsRoot z) {i : ℕ} (hi : k ≤ i) :
    horner p z i = 0 := by
  induction i, hi using Nat.le_induction with
  | base => simpa [char, horner, IsRoot.def, eval_finsetSum] using hz
  | succ i hi ih => rw [horner_succ, ih, h.length _ (Nat.lt_succ_of_le hi)]; simp

/-- **The powers of a number are combinations of the sizes**: `z ^ t = ∑_{i + j = t} (horner i) (a j)`. -/
theorem pow_eq_sum (h : Recursion k p a) (z : ℂ) (t : ℕ) :
    ∑ x ∈ antidiagonal t, horner p z x.1 * a x.2 = z ^ t := by
  have c : ∀ t, ∑ x ∈ antidiagonal t, ((-1 : ℂ) ^ x.1 * p x.1) * a x.2 = if t = 0 then 1 else 0 := fun t => by
    have := congrArg (Int.cast : ℤ → ℂ) (h.count t)
    push_cast at this
    exact this
  have h0 : horner p z 0 = 1 := by simp [horner, h.zero]
  induction t with
  | zero => simpa [h0, h.zero] using c 0
  | succ t ih =>
    have c' := c (t + 1)
    rw [Finset.Nat.sum_antidiagonal_succ, ite_eq_right (Nat.succ_ne_zero t)] at c'
    simp only [pow_zero, h.zero, Nat.cast_one, one_mul] at c'
    rw [Finset.Nat.sum_antidiagonal_succ, h0, one_mul, pow_succ, ← ih, Finset.sum_mul]
    simp only [horner_succ, add_mul, Finset.sum_add_distrib]
    have e : ∑ x ∈ antidiagonal t, z * horner p z x.1 * (a x.2 : ℂ)
        = ∑ x ∈ antidiagonal t, horner p z x.1 * (a x.2 : ℂ) * z := Finset.sum_congr rfl fun x _ => by ring
    rw [e]; linear_combination c'

/-- **Every root of the characteristic polynomial has absolute value at most one.** A larger root would have
powers that grow faster than the sizes. -/
theorem norm_root_le_one (h : Recursion k p a) (ha : PolynomialGrowth a) {z : ℂ}
    (hz : (char k p).IsRoot z) : ‖z‖ ≤ 1 := by
  by_contra hlt
  push Not at hlt
  obtain ⟨C, d, hC⟩ := ha
  obtain ⟨t, ht⟩ := exists_growth_lt ((∑ i ∈ range k, ‖horner p z i‖) * C) d hlt
  refine absurd ht (not_lt.2 ?_)
  rw [← norm_pow, ← pow_eq_sum h z t, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j => horner p z i * (a j : ℂ)), mul_assoc, Finset.sum_mul]
  refine (norm_sum_le _ _).trans ?_
  have b : ∀ i, ‖horner p z i * (a (t - i) : ℂ)‖ ≤ ‖horner p z i‖ * (C * ((t : ℝ) + 1) ^ d) := fun i => by
    rw [norm_mul, Complex.norm_natCast]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    have h1 : (a (t - i) : ℝ) ≤ C * (((t - i : ℕ) : ℝ) + 1) ^ d := by exact_mod_cast hC (t - i)
    refine h1.trans ?_
    have : ((t - i : ℕ) : ℝ) ≤ t := by exact_mod_cast Nat.sub_le t i
    gcongr
  refine (Finset.sum_le_sum fun i _ => b i).trans ?_
  have nn : ∀ i, 0 ≤ ‖horner p z i‖ * (C * ((t : ℝ) + 1) ^ d) := fun i => by positivity
  rcases le_total (t + 1) k with hk | hk
  · exact Finset.sum_le_sum_of_subset_of_nonneg (range_mono hk) fun i _ _ => nn i
  · refine (Finset.sum_subset (range_mono hk) fun i _ hi => ?_).ge
    rw [horner_eq_zero h hz (by simpa using hi), norm_zero, zero_mul]

theorem card_roots (h : Recursion k p a) : Multiset.card (char k p).roots = k := by
  exact (IsAlgClosed.splits (char k p)).natDegree_eq_card_roots.symm.trans (natDegree_char h)

/-- The first rank is the sum of the roots. -/
theorem sum_roots (h : Recursion k p a) (hk : 1 ≤ k) : (char k p).roots.sum = p 1 := by
  have e := (IsAlgClosed.splits (char k p)).nextCoeff_eq_neg_sum_roots_of_monic (monic_char h)
  rw [nextCoeff_of_natDegree_pos (by rw [natDegree_char h]; omega), natDegree_char h,
    coeff_char hk] at e
  simpa using e.symm

theorem re_sum_le (s : Multiset ℂ) (hs : ∀ z ∈ s, ‖z‖ ≤ 1) : s.sum.re ≤ Multiset.card s := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons z s ih =>
    have h1 := (Complex.re_le_norm z).trans (hs z (Multiset.mem_cons_self _ _))
    have h2 := ih fun y hy => hs y (Multiset.mem_cons_of_mem hy)
    simp only [Multiset.sum_cons, Complex.add_re, Multiset.card_cons, Nat.cast_add, Nat.cast_one]
    linarith

theorem eq_one_of_re_sum (s : Multiset ℂ) (hs : ∀ z ∈ s, ‖z‖ ≤ 1)
    (h : (Multiset.card s : ℝ) ≤ s.sum.re) : ∀ z ∈ s, z = 1 := by
  intro z hz
  obtain ⟨t, rfl⟩ := Multiset.exists_cons_of_mem hz
  have h2 := re_sum_le t fun y hy => hs y (Multiset.mem_cons_of_mem hy)
  simp only [Multiset.sum_cons, Complex.add_re, Multiset.card_cons, Nat.cast_add, Nat.cast_one] at h
  have h1 := hs z hz
  have hre : 1 ≤ z.re := by linarith
  have hsq := Complex.sq_norm z
  rw [Complex.normSq_apply] at hsq
  have hn := norm_nonneg z
  have him : z.im = 0 := by nlinarith [mul_self_nonneg z.im]
  exact Complex.ext (by have := Complex.re_le_norm z; simp; linarith) (by simpa using him)

/-- **The rank is at most the degree.** An exact chain of length `k` over a ring whose parts grow like a
power of the degree has at most `k` letters. -/
theorem rank_le_degree (h : Recursion k p a) (ha : PolynomialGrowth a) : p 1 ≤ k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · exact (h.length 1 one_pos).le
  have := re_sum_le _ fun z hz => norm_root_le_one h ha (isRoot_of_mem_roots hz)
  rw [sum_roots h hk, card_roots h, Complex.natCast_re] at this
  exact_mod_cast this

/-- **With as many letters as the degree, the chain has the ranks of the polynomial ring.** -/
theorem ranks_of_eq (h : Recursion k p a) (ha : PolynomialGrowth a) (hn : p 1 = k) (j : ℕ) :
    p j = k.choose j := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · rcases Nat.eq_zero_or_pos j with rfl | hj
    · simp [h.zero]
    · rw [h.length j hj, Nat.choose_eq_zero_of_lt hj]
  rcases lt_or_ge k j with hj | hj
  · rw [h.length j hj, Nat.choose_eq_zero_of_lt hj]
  have h1 := eq_one_of_re_sum (char k p).roots
    (fun z hz => norm_root_le_one h ha (isRoot_of_mem_roots hz))
    (by rw [sum_roots h hk, card_roots h, hn, Complex.natCast_re])
  have hr : (char k p).roots = Multiset.replicate k 1 := by
    rw [Multiset.eq_replicate]; exact ⟨card_roots h, h1⟩
  have e : char k p = (X + C (-1)) ^ k := by
    rw [(IsAlgClosed.splits (char k p)).eq_prod_roots_of_monic (monic_char h), hr]
    simp [sub_eq_add_neg]
  have c := coeff_char (k := k) (p := p) hj
  rw [e, coeff_X_add_C_pow, Nat.sub_sub_self hj, Nat.choose_symm hj] at c
  have := mul_left_cancel₀ (pow_ne_zero j (neg_ne_zero.2 one_ne_zero)) c
  exact_mod_cast this.symm

/-- **With as many letters as the degree, the ring has the size of the polynomial ring.** -/
theorem sizes_of_eq {m : ℕ} (h : Recursion (m + 1) p a) (ha : PolynomialGrowth a) (hn : p 1 = m + 1) (t : ℕ) :
    a t = (m + t).choose m := by
  have hP : (PowerSeries.mk fun j => (-1 : ℤ) ^ j * p j) = (1 - PowerSeries.X) ^ (m + 1) := by
    have e : (1 - PowerSeries.X : PowerSeries ℤ) = PowerSeries.rescale (-1) (1 + PowerSeries.X) := by
      rw [map_add, map_one, PowerSeries.rescale_neg_one_X, sub_eq_add_neg]
    have hc : ∀ j, PowerSeries.coeff j ((1 + PowerSeries.X : PowerSeries ℤ) ^ (m + 1)) = (m + 1).choose j := fun j => by
      rw [← Polynomial.coeff_one_add_X_pow ℤ (m + 1) j, ← Polynomial.coeff_coe]
      simp
    ext j
    rw [e, ← map_pow, PowerSeries.coeff_rescale, PowerSeries.coeff_mk, ranks_of_eq h ha hn, hc]
  have h1 : (1 - PowerSeries.X : PowerSeries ℤ) ^ (m + 1) * PowerSeries.mk (fun t => (a t : ℤ)) = 1 := by
    ext t
    rw [← hP, PowerSeries.coeff_mul, PowerSeries.coeff_one, ← h.count t]
    simp only [PowerSeries.coeff_mk]
  have h2 : PowerSeries.mk (fun t => (a t : ℤ)) = (PowerSeries.invOneSubPow ℤ (m + 1)).val := by
    rw [← one_mul (PowerSeries.invOneSubPow ℤ (m + 1)).val, ← h1, mul_right_comm,
      ← PowerSeries.invOneSubPow_inv_eq_one_sub_pow, (PowerSeries.invOneSubPow ℤ (m + 1)).inv_val, one_mul]
  have h3 := congrArg (PowerSeries.coeff t) h2
  rw [PowerSeries.coeff_mk, PowerSeries.invOneSubPow_val_succ_eq_mk_add_choose, PowerSeries.coeff_mk] at h3
  exact_mod_cast h3

/-- Once a part of the ring is zero, all later parts are zero. -/
def Generated (a : ℕ → ℕ) : Prop := ∀ t, a t = 0 → a (t + 1) = 0

/-- **Degree two has rank two.** -/
theorem rank_eq_of_degree_two (h : Recursion 2 p a) (ha : PolynomialGrowth a) (h2 : p 2 = 1) :
    p 1 = 2 := by
  have hle := rank_le_degree h ha
  have c0 := h.count 0; have c1 := h.count 1; have c2 := h.count 2; have c3 := h.count 3
  have p3 := h.length 3 (by norm_num)
  simp [Finset.Nat.antidiagonal_succ, h.zero, h2, p3] at c0 c1 c2 c3
  interval_cases hp : p 1 <;> simp_all <;> omega

/-- **In degree three the ranks are symmetric**: all roots have absolute value one, so the inverse of a
root is its conjugate. -/
theorem symm_of_degree_three (h : Recursion 3 p a) (ha : PolynomialGrowth a) (h3 : p 3 = 1) :
    p 2 = p 1 := by
  obtain ⟨x, y, z, hr⟩ := Multiset.card_eq_three.1 (card_roots h)
  have hn : ∀ w ∈ (char 3 p).roots, ‖w‖ ≤ 1 := fun w hw =>
    norm_root_le_one h ha (isRoot_of_mem_roots hw)
  have hx := hn x (by simp [hr]); have hy := hn y (by simp [hr]); have hz := hn z (by simp [hr])
  have e : char 3 p = (X - C x) * ((X - C y) * (X - C z)) := by
    rw [(IsAlgClosed.splits (char 3 p)).eq_prod_roots_of_monic (monic_char h), hr]; simp
  have ev : ∀ w : ℂ, w ^ 3 - p 1 * w ^ 2 + p 2 * w - 1 = (w - x) * ((w - y) * (w - z)) := fun w => by
    have := congrArg (eval w) e
    simp [char, Finset.sum_range_succ, h.zero, h3] at this
    linear_combination this
  have e0 := ev 0; have e1 := ev 1; have e2 := ev (-1)
  have s0 : x * y * z = 1 := by linear_combination e0
  have s1 : (p 1 : ℂ) = x + y + z := by linear_combination -(e1 + e2) / 2 + e0
  have s2 : (p 2 : ℂ) = x * y + y * z + z * x := by linear_combination (e1 - e2) / 2
  have n0 : ‖x‖ * ‖y‖ * ‖z‖ = 1 := by rw [← norm_mul, ← norm_mul, s0, norm_one]
  have px := norm_nonneg x; have py := norm_nonneg y; have pz := norm_nonneg z
  have nxy : ‖x‖ * ‖y‖ ≤ 1 := mul_le_one₀ hx py hy
  have nz : ‖z‖ = 1 := by nlinarith [mul_nonneg px py]
  have nxy' : ‖x‖ * ‖y‖ = 1 := by rwa [nz, mul_one] at n0
  have nx : ‖x‖ = 1 := by nlinarith
  have ny : ‖y‖ = 1 := by rwa [nx, one_mul] at nxy'
  have cj : ∀ w : ℂ, ‖w‖ = 1 → w * (starRingEnd ℂ) w = 1 := fun w hw => by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hw]; simp
  have cx := cj x nx; have cy := cj y ny; have cz := cj z nz
  have key : (p 2 : ℂ) = (starRingEnd ℂ) (p 1 : ℂ) := by
    rw [s1, s2, map_add, map_add]
    have a1 : x * y = (starRingEnd ℂ) z := by linear_combination (starRingEnd ℂ) z * s0 - x * y * cz
    have a2 : y * z = (starRingEnd ℂ) x := by linear_combination (starRingEnd ℂ) x * s0 - y * z * cx
    have a3 : z * x = (starRingEnd ℂ) y := by linear_combination (starRingEnd ℂ) y * s0 - z * x * cy
    rw [a1, a2, a3]; ring
  rw [Complex.conj_natCast] at key
  exact_mod_cast key

/-- **Degree three has rank three.** -/
theorem rank_eq_of_degree_three (h : Recursion 3 p a) (ha : PolynomialGrowth a) (hg : Generated a)
    (h3 : p 3 = 1) : p 1 = 3 := by
  have h2 := symm_of_degree_three h ha h3
  have hle := rank_le_degree h ha
  have c0 := h.count 0; have c1 := h.count 1; have c2 := h.count 2; have c3 := h.count 3
  have c4 := h.count 4; have c5 := h.count 5; have c6 := h.count 6
  have p4 := h.length 4 (by norm_num); have p5 := h.length 5 (by norm_num)
  have p6 := h.length 6 (by norm_num)
  have g1 := hg 1; have g2 := hg 2; have g3 := hg 3; have g4 := hg 4; have g5 := hg 5
  simp [Finset.Nat.antidiagonal_succ, h.zero, h2, h3, p4, p5, p6] at c0 c1 c2 c3 c4 c5 c6
  interval_cases hp : p 1 <;> simp_all <;> omega

end MathlibExt.RegularRank
