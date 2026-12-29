/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Polylog.Formal
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# `Li_{1,1}` is a combination of dilogarithms, as formal power series

Convention (Goncharov): `Li_{1,1}(x, y) = Σ_{0 < m < n} x^m y^n / (m n)`. Over any commutative
`ℚ`-algebra `R` and for any `x : R`, as power series in `Y`,

  `Li_{1,1}(x, Y) = Li₂((x - 1) Y / (1 - Y)) - Li₂(-Y / (1 - Y)) - Li₂(x Y)`.

The denominators `m n` are part of the definition of the series, so a `ℚ`-algebra is the natural
base. Comparing coefficients of `Y^n`, the statement is the finite identity
`Σ_{k ≤ n} C(n, k) (a^k - (-1)^k) / k = Σ_{m ≤ n} (1 + a)^m / m` (`sum_choose_smul`), an induction on
`n` whose step is the binomial theorem.

-- Ref: [gangl2016-weight4] §1.1, §3.1
-/

set_option autoImplicit false

namespace MathlibExt.Polylog

open PowerSeries Finset MathlibExt.Polylog.Formal

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- `Li_{1,1}(x, Y) = Σ_{0 < m < n} x^m Y^n / (m n)` as a power series in `Y`. -/
noncomputable def LiOneOne (x : R) : R⟦X⟧ :=
  mk fun n => ∑ m ∈ Ioo 0 n, ((m * n : ℚ)⁻¹) • x ^ m

/-- `Σ_{k < n + 1} C(n, k) (a^k - (-1)^k) / k = Σ_{m < n + 1} (1 + a)^m / m`; the terms with `k = 0`
and `m = 0` are zero. -/
theorem sum_choose_smul (a : R) (n : ℕ) :
    ∑ k ∈ range (n + 1), ((n.choose k : ℚ) * (k : ℚ)⁻¹) • (a ^ k - (-1) ^ k)
      = ∑ m ∈ range (n + 1), ((m : ℚ)⁻¹) • (1 + a) ^ m := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ (fun m => ((m : ℚ)⁻¹) • (1 + a) ^ m), ← ih]
    have e1 : ∑ k ∈ range (n + 1), ((n.choose k : ℚ) * (k : ℚ)⁻¹) • (a ^ k - (-1) ^ k)
        = ∑ k ∈ range (n + 2), ((n.choose k : ℚ) * (k : ℚ)⁻¹) • (a ^ k - (-1) ^ k) := by
      rw [sum_range_succ _ (n + 1)]; simp
    have e2 : ∀ b : R, (1 + b) ^ (n + 1)
        = ∑ k ∈ range (n + 2), ((n + 1).choose k : ℚ) • b ^ k := fun b => by
      rw [add_comm, add_pow]
      refine sum_congr rfl fun k _ => ?_
      rw [one_pow, mul_one, mul_comm, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
    have e3 : ((n + 1 : ℕ) : ℚ)⁻¹ • (1 + a) ^ (n + 1)
        = ∑ k ∈ range (n + 2), (((n + 1 : ℕ) : ℚ)⁻¹ * ((n + 1).choose k : ℚ)) •
            (a ^ k - (-1) ^ k) := by
      have h0 := e2 (-1)
      rw [add_neg_cancel, zero_pow (Nat.succ_ne_zero n)] at h0
      rw [← sub_zero ((1 + a) ^ (n + 1)), h0, e2 a, ← sum_sub_distrib, smul_sum]
      exact sum_congr rfl fun k _ => by rw [← smul_sub, smul_smul]
    rw [e1, e3, ← sum_add_distrib]
    refine sum_congr rfl fun k _ => ?_
    rw [← add_smul]
    rcases k with - | k
    · simp
    · congr 1
      have h1 : ((n + 1).choose (k + 1) : ℚ) = n.choose k + n.choose (k + 1) := by
        exact_mod_cast Nat.choose_succ_succ n k
      have h2 : ((n + 1 : ℕ) : ℚ) * n.choose k = (n + 1).choose (k + 1) * ((k + 1 : ℕ) : ℚ) := by
        exact_mod_cast Nat.add_one_mul_choose_eq n k
      have hk : ((k + 1 : ℕ) : ℚ) ≠ 0 := by positivity
      have hn : ((n + 1 : ℕ) : ℚ) ≠ 0 := by positivity
      have h3 : ((n + 1 : ℕ) : ℚ)⁻¹ * ((n + 1).choose (k + 1) : ℚ)
          = (n.choose k : ℚ) * ((k + 1 : ℕ) : ℚ)⁻¹ := by
        rw [eq_mul_inv_iff_mul_eq₀ hk, mul_assoc, ← h2, inv_mul_cancel_left₀ hn]
      rw [h3, h1]; ring

/-- The coefficients of `Li₂(a Y / (1 - Y))`: `C(n, k) a^k / k`, summed over `k ≤ n`, over `n`. -/
theorem coeff_Li_two_subst (a : R) (n : ℕ) :
    coeff n ((Li R 2).subst (C a * X * mk 1))
      = (n : ℚ)⁻¹ • ∑ k ∈ range (n + 1), ((n.choose k : ℚ) * (k : ℚ)⁻¹) • a ^ k := by
  have hs : HasSubst (C a * X * mk 1 : R⟦X⟧) := HasSubst.of_constantCoeff_zero' (by simp)
  have hc : ∀ k, coeff n ((C a * X * mk 1 : R⟦X⟧) ^ (k + 1))
      = if k + 1 ≤ n then ((n - 1).choose k : R) * a ^ (k + 1) else 0 := fun k => by
    rw [mul_pow, mul_pow, ← map_pow, mul_assoc, coeff_C_mul, coeff_X_pow_mul',
      mk_one_pow_eq_mk_choose_add]
    split_ifs with h
    · rw [coeff_mk, show k + (n - (k + 1)) = n - 1 by omega, mul_comm]
    · rw [mul_zero]
  rw [coeff_subst' hs, finsum_eq_sum_of_support_subset (s := range (n + 1))]
  · rw [smul_sum]
    refine sum_congr rfl fun k hk => ?_
    rcases k with - | k
    · simp
    · have hk' : k + 1 ≤ n := by simpa [Nat.lt_succ_iff] using hk
      rw [hc, if_pos hk', coeff_Li, if_neg (Nat.succ_ne_zero k), smul_eq_mul, smul_smul,
        ← Algebra.smul_def, ← nsmul_eq_mul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul]
      congr 1
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have h2 : ((m + 1 : ℕ) : ℚ) * m.choose k = (m + 1).choose (k + 1) * ((k + 1 : ℕ) : ℚ) := by
        exact_mod_cast Nat.add_one_mul_choose_eq m k
      have hk : ((k + 1 : ℕ) : ℚ) ≠ 0 := by positivity
      have hn : ((m + 1 : ℕ) : ℚ) ≠ 0 := by positivity
      rw [Nat.add_sub_cancel, eq_inv_mul_iff_mul_eq₀ hn, mul_left_comm, h2, sq, mul_inv]
      rw [show ((k + 1 : ℕ) : ℚ)⁻¹ * ((k + 1 : ℕ) : ℚ)⁻¹ * ((m + 1).choose (k + 1) *
        ((k + 1 : ℕ) : ℚ)) = ((m + 1).choose (k + 1) * ((k + 1 : ℕ) : ℚ)⁻¹) *
        (((k + 1 : ℕ) : ℚ)⁻¹ * ((k + 1 : ℕ) : ℚ)) by ring, inv_mul_cancel₀ hk, mul_one]
  · intro k hk
    rcases k with - | k
    · simp
    · by_contra h
      refine hk ?_
      beta_reduce
      rw [hc, if_neg (by simpa [Nat.lt_succ_iff] using h), smul_zero]

/-- **Depth reduction of `Li_{1,1}`**, as formal power series in `Y` over any commutative
`ℚ`-algebra, for every `x : R`:
`Li_{1,1}(x, Y) = Li₂((x - 1) Y / (1 - Y)) - Li₂(-Y / (1 - Y)) - Li₂(x Y)`.
Here `mk 1 = Σ Y^n` is `1 / (1 - Y)`. -/
theorem LiOneOne_eq (x : R) :
    LiOneOne x = (Li R 2).subst (C (x - 1) * X * mk 1) - (Li R 2).subst (C (-1) * X * mk 1)
      - (Li R 2).subst (C x * X) := by
  ext n
  have h3 : coeff n ((Li R 2).subst (C x * X : R⟦X⟧)) = ((n : ℚ)⁻¹ * (n : ℚ)⁻¹) • x ^ n := by
    have hc : ∀ k, coeff n ((C x * X : R⟦X⟧) ^ k) = if n = k then x ^ k else 0 := fun k => by
      rw [mul_pow, ← map_pow, coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
    rw [coeff_subst' (HasSubst.of_constantCoeff_zero' (by simp)),
      finsum_eq_single _ n fun k hk => by rw [hc, if_neg hk.symm, smul_zero], hc, if_pos rfl,
      coeff_Li, smul_eq_mul]
    rcases n with - | n
    · simp
    · rw [if_neg (Nat.succ_ne_zero n), ← Algebra.smul_def, sq, mul_inv]
  rw [map_sub, map_sub, coeff_Li_two_subst, coeff_Li_two_subst, h3, ← smul_sub, ← sum_sub_distrib]
  simp only [← smul_sub]
  rw [sum_choose_smul, add_sub_cancel, sum_range_succ, smul_add, smul_smul, add_sub_cancel_right,
    LiOneOne, coeff_mk, smul_sum]
  refine sum_subset_zero_on_sdiff (fun m hm => mem_range.2 (mem_Ioo.1 hm).2) (fun m hm => ?_)
    fun m _ => by rw [smul_smul, mul_inv, mul_comm]
  have hm0 : m = 0 := by
    have := mem_sdiff.1 hm
    simp only [mem_range, mem_Ioo, not_and] at this
    omega
  simp [hm0]

end MathlibExt.Polylog
