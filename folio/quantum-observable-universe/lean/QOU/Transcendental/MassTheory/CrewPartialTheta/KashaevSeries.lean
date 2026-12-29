import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevSeries.FormalSeriesEq

/-!
# Resurgence of partial theta series: the series of the Kashaev invariant

A step of `Corollary15`.

Archimedean step: T2 value_eq
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- **The value at a rational point.** The partial theta series of `-χ/2` has the limit
`e(αc) J_N(e(α))` at a rational number `α` with denominator `N`. -/
theorem value_eq (h : Good s t) (α : ℚ) {z : ℂˣ} (hz : (z : ℂ) = exp (2 * π * I * α)) :
    Tendsto (fun y : ℝ => partialTheta (halfChi s t) ((α / (4 * s * t : ℕ) : ℚ) + I * y))
      (𝓝[>] 0) (𝓝 (exp (2 * π * I * α * ((preExp s t 0 : ℚ) : ℂ)) *
        lev z (torusJones s t α.den))) := by
  have hs0 := h.one_lt
  have ht0 := h.lt
  have hs : (s : ℂ) ≠ 0 := by exact_mod_cast (show s ≠ 0 by omega)
  have ht : (t : ℂ) ≠ 0 := by exact_mod_cast (show t ≠ 0 by omega)
  set N := α.den with hNd
  have hN : 0 < N := α.den_pos
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have hαN : (α : ℂ) * N = α.num := by exact_mod_cast Rat.mul_den_eq_num α
  have hzN : z ^ N = 1 := Units.ext (by
    rw [Units.val_pow_eq_pow_val, hz, ← exp_nat_mul, Units.val_one]
    exact exp_eq_one_iff.2 ⟨α.num, by linear_combination (2 * π * I) * hαN⟩)
  have hzpow : ∀ n : ℤ, ((z ^ n : ℂˣ) : ℂ) = exp (2 * π * I * α * n) := fun n => by
    rw [Units.val_zpow_eq_zpow_val, hz, ← exp_int_mul]; ring_nf
  set r : ℚ := α / (4 * s * t : ℕ) with hr
  have hrc : (r : ℂ) = α / (4 * s * t) := by rw [hr]; push_cast; ring
  set M := 2 * s * t with hM
  have hMc : (M : ℂ) = 2 * s * t := by rw [hM]; push_cast; ring
  have hMz : (M : ℤ) = 2 * s * t := by rw [hM]; push_cast; ring
  have hM0 : 0 < M := by have : 0 < s := by omega
                         have : 0 < t := by omega
                         positivity
  set f := halfChi s t with hf
  have hf0 : EvenPeriodic M f := evenPeriodic_ggen h.res₁_pos h.res_lt h.res₂_lt
  set ex : ℤ → ℂ := fun n => exp (2 * π * I * n ^ 2 * r) with hex
  -- periodicity and symmetry of the exponential on the odd integers and in general
  have hexp : ∀ n j : ℤ, ex (n + (M * N : ℕ) * j) = ex n := fun n j => by
    refine exp_eq_exp_iff_exists_int.2 ⟨α.num * (n * j + s * t * N * j ^ 2), ?_⟩
    rw [hrc]; push_cast; rw [hMc, ← hαN]; field_simp; ring
  have hsymm : ∀ n : ℤ, ex (M * N - n) = ex n := fun n => by
    refine exp_eq_exp_iff_exists_int.2 ⟨α.num * (s * t * N - n), ?_⟩
    rw [hrc]; push_cast; rw [hMc, ← hαN]; field_simp; ring
  -- the exponents of Morton's formula
  have hgen := h.genus_cast
  have hphase : ∀ (E n : ℤ), (4 * s * t * E = n ^ 2 - 2 * s * t * N * (n - 1) +
      4 * s * t * genus s t - (s * t - s - t) ^ 2) → (∃ m : ℤ, n = 2 * m + 1) →
      exp (2 * π * I * α * ((preExp s t 0 : ℚ) : ℂ)) * ((z ^ E : ℂˣ) : ℂ) = ex n := by
    rintro E n hE ⟨m, hm⟩
    rw [hzpow, ← exp_add]
    refine exp_eq_exp_iff_exists_int.2 ⟨-(α.num * m), ?_⟩
    have hE' : (4 * s * t * E : ℂ) = n ^ 2 - 2 * s * t * N * (n - 1) +
      4 * s * t * genus s t - (s * t - s - t) ^ 2 := by exact_mod_cast hE
    have hE2 : (E : ℂ) = (n ^ 2 - 2 * s * t * N * (n - 1) +
      4 * s * t * genus s t - (s * t - s - t) ^ 2) / (4 * s * t) := by
      rw [eq_div_iff (by simp [hs, ht])]; linear_combination hE'
    have hm' : (n : ℂ) = 2 * m + 1 := by exact_mod_cast hm
    rw [hE2, hrc, preExp, Int.cast_neg, Int.cast_mul, ← hαN]
    push_cast
    rw [hm']
    field_simp
    ring
  have hodd₁ : ∀ j : ℤ, ∃ m : ℤ, 2 * s * t * j + (s * t - s - t) = 2 * m + 1 := fun j =>
    ⟨s * t * j + genus s t - 1, by linear_combination -hgen⟩
  have hodd₂ : ∀ j : ℤ, ∃ m : ℤ, 2 * s * t * j + (s * t + s - t) = 2 * m + 1 := fun j =>
    ⟨s * t * j + genus s t - 1 + s, by linear_combination -hgen⟩
  set P := exp (2 * π * I * α * ((preExp s t 0 : ℚ) : ℂ)) with hP
  have p₁ : ∀ j : ℕ, P * ((z ^ exp₁ s t N j : ℂˣ) : ℂ) = ex (M * j + res₁ s t) := fun j => by
    rw [hphase _ _ (h.four_exp₁ N j) (hodd₁ j), h.res₁_cast, hM]; push_cast; rfl
  have p₂ : ∀ j : ℕ, P * ((z ^ exp₂ s t N j : ℂˣ) : ℂ) = ex (M * j + res₂ s t) := fun j => by
    rw [hphase _ _ (h.four_exp₂ N j) (hodd₂ j), h.res₂_cast, hM]; push_cast; rfl
  have hzero : ∑ j ∈ range N, (ex (M * j + res₁ s t) - ex (M * j + res₂ s t)) = 0 := by
    have := congrArg (P * ·) (h.sum_exp_eq_zero (fun (x : ℂ) => (self_eq_neg (a := x)).1) hN hzN)
    simp only [mul_sum, mul_sub, p₁, p₂, mul_zero] at this
    exact this
  -- the twisted function
  have hg : EvenPeriodic (M * N) (twist f r) := by
    refine ⟨Nat.mul_pos hM0 hN, fun n => ?_, twist_even hf0.even r, by simp [twist, hf0.zero], ?_⟩
    · have h1 := hexp n 1
      simp only [hex, mul_one] at h1
      rw [twist, twist, h1]
      congr 1
      rw [Nat.cast_mul]; exact hf0.per_mul n N
    · have h3 := sum_ggen_periods (c := (-1 / 2 : ℂ)) h.res₁_pos h.res_lt h.res₂_lt N ex hsymm
      rw [hzero, mul_zero] at h3
      exact h3
  have hlim : Tendsto (fun y : ℝ => partialTheta f (r + I * y)) (𝓝[>] 0)
      (𝓝 (∑' l, medCoeff (M * N) (twist f r) l)) := by
    refine ((hg.tendsto_partialTheta one_pos le_rfl).comp (tendsto_vertical le_rfl)).congr'
      (eventually_nhdsWithin_of_forall fun y hy => ?_)
    exact (hf0.partialTheta_add r (by simpa using hy)).symm
  convert hlim using 2
  have h5 : ∑' l, medCoeff (M * N) (twist f r) l = -((M * N : ℕ) / 2) * bernSum (M * N) (twist f r)
      2 := by
    have h6 := (hasSum_four one_ne_zero (M * N) (twist f r)).mul_left (-((M * N : ℕ) / (2 * π ^ 2)
        : ℂ))
    have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    refine (h6.congr_fun fun l => ?_).tsum_eq.trans ?_
    · rw [medCoeff, mul_one]
      rcases Nat.eq_zero_or_pos l with rfl | hl
      · simp
      · have : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
        field_simp
    · norm_num [Nat.factorial]; field_simp
  set B : ℤ → ℂ := fun n => (n / (M * N)) ^ 2 - n / (M * N) + 1 / 6 with hB
  have hMN : (M * N : ℂ) ≠ 0 := by rw [hMc]; simp [hs, ht, hNc]
  have h7 : bernSum (M * N) (twist f r) 2 = ∑ k ∈ range (M * N),
      ggen M (res₁ s t) (res₂ s t) (-1 / 2 : ℂ) k * (ex k * B k) := by
    refine sum_congr rfl fun k _ => ?_
    have : ((Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli 2)).eval
        ((k : ℝ) / (M * N : ℕ))) = ((k : ℝ) / (M * N : ℕ)) ^ 2 - (k : ℝ) / (M * N : ℕ) + 1 / 6 := by
      generalize (k : ℝ) / (M * N : ℕ) = y
      simp [Polynomial.bernoulli_def, sum_range_succ, bernoulli_one,
          bernoulli_eq_bernoulli'_of_ne_one,
        bernoulli'_two, Nat.choose]
      ring
    rw [this, twist, mul_assoc]
    congr 1
    simp only [hex, hB]; push_cast; ring
  rw [h5, h7, sum_ggen_periods h.res₁_pos h.res_lt h.res₂_lt N (fun n => ex n * B n) fun n => by
    beta_reduce
    rw [hsymm]
    congr 1
    simp only [hB]; push_cast; simp only [hMc]; field_simp; ring]
  have h8 := congrArg (P * ·) (h.torusJones_root hN hzN)
  simp only [mul_sum, mul_sub] at h8
  have h9 : ∀ j : ℕ, P * (((exp₁ s t N j : ℤ) : ℂ) * ((z ^ exp₁ s t N j : ℂˣ) : ℂ)) =
      (N * (M * N / 2) * B (M * j + res₁ s t) + (N / 2 - (preExp s t 0 : ℚ) - s * t * N ^ 2 / 6)) *
        ex (M * j + res₁ s t) := fun j => by
    rw [mul_left_comm, p₁]
    congr 1
    have := h.four_exp₁ N j
    have hE' : (4 * s * t * exp₁ s t N j : ℂ) = (2 * s * t * j + (s * t - s - t)) ^ 2 -
      2 * s * t * N * (2 * s * t * j + (s * t - s - t) - 1) +
        4 * s * t * genus s t - (s * t - s - t) ^ 2 := by exact_mod_cast this
    simp only [hB, h.res₁_cast, preExp]
    push_cast
    rw [hMc]
    field_simp
    linear_combination 24 * hE'
  have h10 : ∀ j : ℕ, P * (((exp₂ s t N j : ℤ) : ℂ) * ((z ^ exp₂ s t N j : ℂˣ) : ℂ)) =
      (N * (M * N / 2) * B (M * j + res₂ s t) + (N / 2 - (preExp s t 0 : ℚ) - s * t * N ^ 2 / 6)) *
        ex (M * j + res₂ s t) := fun j => by
    rw [mul_left_comm, p₂]
    congr 1
    have := h.four_exp₂ N j
    have hE' : (4 * s * t * exp₂ s t N j : ℂ) = (2 * s * t * j + (s * t + s - t)) ^ 2 -
      2 * s * t * N * (2 * s * t * j + (s * t + s - t) - 1) +
        4 * s * t * genus s t - (s * t - s - t) ^ 2 := by exact_mod_cast this
    simp only [hB, h.res₂_cast, preExp]
    push_cast
    rw [hMc]
    field_simp
    linear_combination 24 * hE'
  refine mul_left_cancel₀ hNc ?_
  have h11 := congrArg ((N / 2 - (preExp s t 0 : ℚ) - s * t * N ^ 2 / 6 : ℂ) * ·) hzero
  simp only [mul_sum, mul_zero] at h11
  rw [mul_left_comm, h8, sum_congr rfl fun j _ => by rw [h9, h10], mul_sum, mul_sum, mul_sum,
    ← sub_eq_zero, ← sum_sub_distrib, ← h11]
  refine sum_congr rfl fun j _ => ?_
  push_cast; simp only [hMc, hMz]; ring

end QOU.MassTheory.CrewPartialTheta
