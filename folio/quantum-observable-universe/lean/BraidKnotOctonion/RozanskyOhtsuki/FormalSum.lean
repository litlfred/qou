/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.FormalIntegral

/-!
# The formal Gaussian integral by powers of `x = q - 1`

The loop series is a sum over exponents and over powers of `h`. This file rewrites it, up to a given
order, as a finite sum over powers of `x`, with the coefficients `coeffX` of the coloured Jones
polynomial.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The coefficient of `∏ α_j ^ (2 m_j + 1) x ^ n` in the expansion of the coloured Jones
polynomial in powers of `x = q - 1`. -/
noncomputable def coeffX (L : ColouredJones ι) (m : ι → ℕ) (n : ℕ) : ℚ :=
  coeff n (toX (PowerSeries.mk (L.D m)))

theorem X_dvd_halfLog : X ∣ halfLog := X_dvd_iff.2 (by
  rw [← coeff_zero_eq_constantCoeff_apply]; exact ord_halfLog 0 one_pos)

theorem X_pow_dvd_toX {n : ℕ} {g : ℚ⟦X⟧} (h : X ^ n ∣ g) : X ^ n ∣ toX g := by
  obtain ⟨g', rfl⟩ := h
  rw [toX_mul, toX_pow, toX_X]
  exact Dvd.dvd.mul_right (pow_dvd_pow_of_dvd X_dvd_halfLog n) _

theorem coeffX_ne_zero {L : ColouredJones ι} {m : ι → ℕ} {n : ℕ} (h : coeffX L m n ≠ 0) (i : ι) :
    m i + ∑ j, m j ≤ n := by
  by_contra hcon
  refine h (X_pow_dvd_iff.1 (X_pow_dvd_toX (n := m i + ∑ j, m j) (X_pow_dvd_iff.2 fun k hk => ?_)) n
    (not_le.1 hcon))
  rw [coeff_mk]
  by_contra hne
  exact absurd (L.bound m k hne i) (not_le.2 hk)

theorem coeffX_sum_le {L : ColouredJones ι} {m : ι → ℕ} {n : ℕ} (h : coeffX L m n ≠ 0) :
    ∑ j, m j ≤ n := by
  rcases isEmpty_or_nonempty ι with hι | ⟨⟨i⟩⟩
  · simp
  · exact (Nat.le_add_left _ _).trans (coeffX_ne_zero h i)

/-- The expansion of the coloured Jones polynomial in powers of `x`, with coefficients in a fixed
range of exponents. -/
theorem mk_D_eq (L : ColouredJones ι) (m : ι → ℕ) :
    PowerSeries.mk (L.D m) = X ^ (∑ j, m j) * PowerSeries.mk fun n => L.D m (n + ∑ j, m j) := by
  ext n
  rw [coeff_mk, coeff_X_pow_mul']
  split_ifs with h
  · rw [coeff_mk, Nat.sub_add_cancel h]
  · by_contra hne
    rcases isEmpty_or_nonempty ι with hι | ⟨⟨i⟩⟩
    · simp at h
    · exact h ((Nat.le_add_left _ _).trans (L.bound m n hne i))

variable {E : Type*} [CommRing E] [Algebra ℚ E] [Algebra ℚ⟦X⟧ E] [IsScalarTower ℚ ℚ⟦X⟧ E]

omit [Algebra ℚ E] [IsScalarTower ℚ ℚ⟦X⟧ E] in
theorem algebraMap_mem_mult {n : ℕ} {g : ℚ⟦X⟧} (h : X ^ n ∣ g) :
    algebraMap ℚ⟦X⟧ E g ∈ mult (psr E) (xE E) n := by
  obtain ⟨g', rfl⟩ := h
  exact ⟨algebraMap ℚ⟦X⟧ E g', ⟨g', rfl⟩, by rw [map_mul, map_pow]; rfl⟩

/-- The contribution of one exponent to the formal Gaussian integral. -/
theorem formal_term (L : ColouredJones ι) (f : ι → ℤ) {u : E}
    (hu : u * algebraMap ℚ⟦X⟧ E lnS = 1) {w : (ι → ℕ) → E}
    (hw : ∀ m, w m * algebraMap ℚ⟦X⟧ E halfLog ^ (∑ j, m j) =
      algebraMap ℚ⟦X⟧ E (toX (∏ j, shiftedMoment (f j) (m j))))
    {h M : ℕ} (hM : Fintype.card ι * h + h + 1 ≤ M) (m : ι → ℕ) :
    w m * ∑ n ∈ range M, algebraMap ℚ E (coeffX L m n) * xE E ^ n -
      algebraMap ℚ⟦X⟧ E (toX ((PowerSeries.mk fun n => L.D m (n + ∑ j, m j)) *
        ∏ j, shiftedMoment (f j) (m j))) ∈ mult (psr E) (xE E) (h + 1) := by
  set s := ∑ j, m j with hs
  set V := psr E
  have hx : xE E ∈ V := xE_mem_psr
  have h2 := two_u_mul (E := E) hu
  have hxu : xE E * (algebraMap ℚ E 2 * u) ∈ V := by
    rw [show xE E * (algebraMap ℚ E 2 * u) = algebraMap ℚ E 2 * (xE E * u) by ring]
    exact V.mul_mem (algebraMap_mem_psr _) (xE_mul_mem hu)
  -- `x ^ s w` is a power series
  have hsw : xE E ^ s * w m ∈ V := by
    have e : xE E ^ s * w m = algebraMap ℚ⟦X⟧ E (toX (∏ j, shiftedMoment (f j) (m j))) *
        (xE E * (algebraMap ℚ E 2 * u)) ^ s := by
      rw [← hw, mul_pow]
      have : (algebraMap ℚ E 2 * u) ^ s * algebraMap ℚ⟦X⟧ E halfLog ^ s = 1 := by
        rw [← mul_pow, h2, one_pow]
      linear_combination (-(xE E ^ s * w m)) * this
    rw [e]
    exact V.mul_mem ⟨_, rfl⟩ (V.pow_mem hxu _)
  by_cases hsmall : s ≤ Fintype.card ι * h
  · -- the truncation is harmless
    obtain ⟨T, hT⟩ : (X : ℚ⟦X⟧) ^ M ∣ toX (PowerSeries.mk (L.D m)) -
        ∑ n ∈ range M, C (coeffX L m n) * X ^ n := by
      rw [X_pow_dvd_iff]
      intro k hk
      rw [map_sub, map_sum]
      simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
      rw [sum_ite_eq (range M) k, if_pos (mem_range.2 hk), coeffX, sub_self]
    have hT' := congrArg (algebraMap ℚ⟦X⟧ E) hT
    rw [map_sub, map_sum, map_mul, map_pow] at hT'
    simp only [map_mul, map_pow, algebraMap_C] at hT'
    rw [mk_D_eq, toX_mul, toX_pow, toX_X, map_mul, map_pow] at hT'
    refine ⟨-(xE E ^ (M - s - (h + 1)) * (xE E ^ s * w m) * algebraMap ℚ⟦X⟧ E T), V.neg_mem
      (V.mul_mem (V.mul_mem (V.pow_mem hx _) hsw) ⟨T, rfl⟩), ?_⟩
    have e : xE E ^ (h + 1) * (xE E ^ (M - s - (h + 1)) * xE E ^ s) = xE E ^ M := by
      rw [← pow_add, ← pow_add]; congr 1; omega
    rw [toX_mul, map_mul, ← hw, ← hs]
    change algebraMap ℚ⟦X⟧ E halfLog ^ s * _ -
      ∑ n ∈ range M, algebraMap ℚ E (coeffX L m n) * xE E ^ n = xE E ^ M * _ at hT'
    linear_combination (-w m) * hT' + w m * algebraMap ℚ⟦X⟧ E T * e
  · -- both terms are small
    obtain ⟨i, hi⟩ : ∃ i, h + 1 ≤ m i := by
      by_contra hcon
      push_neg at hcon
      refine hsmall ?_
      calc s ≤ ∑ _j : ι, h := sum_le_sum fun j _ => Nat.le_of_lt_succ (hcon j)
        _ = Fintype.card ι * h := by simp
    refine AddSubgroup.sub_mem _ ?_ ?_
    · rw [mul_sum]
      refine AddSubgroup.sum_mem _ fun n _ => ?_
      by_cases hc : coeffX L m n = 0
      · rw [hc, map_zero, zero_mul, mul_zero]; exact AddSubgroup.zero_mem _
      · have hn := coeffX_ne_zero hc i
        refine ⟨xE E ^ (n - s - (h + 1)) * (xE E ^ s * w m) * algebraMap ℚ E (coeffX L m n),
          V.mul_mem (V.mul_mem (V.pow_mem hx _) hsw) (algebraMap_mem_psr _), ?_⟩
        have e : xE E ^ (h + 1) * (xE E ^ (n - s - (h + 1)) * xE E ^ s) = xE E ^ n := by
          rw [← pow_add, ← pow_add]; congr 1; omega
        linear_combination (-(w m * algebraMap ℚ E (coeffX L m n))) * e
    · refine algebraMap_mem_mult (X_pow_dvd_toX (Dvd.dvd.mul_right
        (X_pow_dvd_iff.2 fun k hk => ?_) _))
      rw [coeff_mk]
      by_contra hne
      have := L.bound m _ hne i
      omega

/-- **The formal Gaussian integral as a sum over the orders in `x`.** -/
theorem formal_sum (L : ColouredJones ι) (f : ι → ℤ) {u : E}
    (hu : u * algebraMap ℚ⟦X⟧ E lnS = 1) {w : (ι → ℕ) → E}
    (hw : ∀ m, w m * algebraMap ℚ⟦X⟧ E halfLog ^ (∑ j, m j) =
      algebraMap ℚ⟦X⟧ E (toX (∏ j, shiftedMoment (f j) (m j))))
    {h M : ℕ} (hM : Fintype.card ι * h + h + 1 ≤ M) :
    ∑ n ∈ range M, xE E ^ n * ∑ m ∈ Fintype.piFinset fun _ => range (n + 1),
        algebraMap ℚ E (coeffX L m n) * w m -
      algebraMap ℚ⟦X⟧ E (toX (gaussianIntegral L f)) ∈ mult (psr E) (xE E) (h + 1) := by
  set B : Finset (ι → ℕ) := Fintype.piFinset fun _ => range M with hB
  have hsub : ∀ {n}, n < M → (Fintype.piFinset fun _ : ι => range (n + 1)) ⊆ B := fun {n} hn =>
    Fintype.piFinset_subset _ _ fun _ => range_subset_range.2 hn
  have h1 : ∑ n ∈ range M, xE E ^ n * ∑ m ∈ Fintype.piFinset fun _ => range (n + 1),
      algebraMap ℚ E (coeffX L m n) * w m =
        ∑ m ∈ B, w m * ∑ n ∈ range M, algebraMap ℚ E (coeffX L m n) * xE E ^ n := by
    simp_rw [mul_sum]
    rw [sum_comm (s := B)]
    refine sum_congr rfl fun n hn => ?_
    rw [← sum_subset (hsub (mem_range.1 hn)) fun m _ hm => ?_]
    · exact sum_congr rfl fun m _ => by ring
    · obtain ⟨i, hi⟩ : ∃ i, n < m i := by
        by_contra hcon
        push_neg at hcon
        exact hm (Fintype.mem_piFinset.2 fun i => mem_range.2 (Nat.lt_succ_of_le (hcon i)))
      have : coeffX L m n = 0 := by
        by_contra hne
        have := coeffX_ne_zero hne i
        omega
      rw [this, map_zero, zero_mul, mul_zero]
  have h2 : algebraMap ℚ⟦X⟧ E (toX (gaussianIntegral L f)) -
      ∑ m ∈ B, algebraMap ℚ⟦X⟧ E (toX ((PowerSeries.mk fun n => L.D m (n + ∑ j, m j)) *
        ∏ j, shiftedMoment (f j) (m j))) ∈ mult (psr E) (xE E) (h + 1) := by
    have e : algebraMap ℚ⟦X⟧ E (toX (gaussianIntegral L f)) -
      ∑ m ∈ B, algebraMap ℚ⟦X⟧ E (toX ((PowerSeries.mk fun n => L.D m (n + ∑ j, m j)) *
        ∏ j, shiftedMoment (f j) (m j))) = algebraMap ℚ⟦X⟧ E (toX (gaussianIntegral L f -
          ∑ m ∈ B, (PowerSeries.mk fun n => L.D m (n + ∑ j, m j)) *
            ∏ j, shiftedMoment (f j) (m j))) := by
      simp only [← toXHom_apply, map_sub, map_sum]
    rw [e]
    refine algebraMap_mem_mult (X_pow_dvd_toX (X_pow_dvd_iff.2 fun k hk => ?_))
    rw [map_sub, gaussianIntegral, coeff_mk, map_sum,
      sum_subset (hsub (show k < M by omega)) fun m _ hm => ?_, sub_self]
    obtain ⟨i, hi⟩ : ∃ i, k < m i := by
      by_contra hcon
      push_neg at hcon
      exact hm (Fintype.mem_piFinset.2 fun i => mem_range.2 (Nat.lt_succ_of_le (hcon i)))
    refine X_pow_dvd_iff.1 (Dvd.dvd.mul_right (X_pow_dvd_iff.2 fun l hl => ?_) _) k hi
    rw [coeff_mk]
    by_contra hne
    have := L.bound m _ hne i
    omega
  have h3 := AddSubgroup.sum_mem (mult (psr E) (xE E) (h + 1)) (t := B) fun m _ =>
    formal_term L f hu hw hM m
  have h4 := AddSubgroup.sub_mem _ h3 h2
  convert h4 using 1
  rw [h1, sum_sub_distrib]; ring

end BraidKnotOctonion.RozanskyOhtsuki
