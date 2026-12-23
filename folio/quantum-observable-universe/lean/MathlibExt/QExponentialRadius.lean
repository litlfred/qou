/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Analytic.RadiusLiminf
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Analysis.Complex.Basic

/-!
# The radius of convergence of the `q`-exponential

`[n]_q = 1 + q + ⋯ + q^{n-1}`, `[n]_q! = [1]_q ⋯ [n]_q`, and `exp_q(x) = ∑ xⁿ / [n]_q!`.

* `radius_of_one_lt` : if `1 < ‖q‖`, the series is entire.
* `radius_of_lt_one` : if `‖q‖ < 1`, the radius is `‖1 - q‖⁻¹`.
* `radius_of_norm_eq_one` : if `‖q‖ = 1` and `q` is not a root of unity, the radius is
  `‖1 - q‖⁻¹ · liminf ‖1 - qⁿ‖^{1/n}`.

The first two hold over every nontrivially normed field. For the third let
`c n = 1 / ((1 - q) ⋯ (1 - qⁿ))` and `C = ∑ c n xⁿ`. The equation `(1 - x) C(x) = C(q x)` gives
`x C' / C = ∑ xⁿ / (1 - qⁿ)`, and `1 / C` has the coefficients `± q^{n(n-1)/2} c n`, of the same
absolute values as those of `C`. So the series `C` and `∑ xⁿ / (1 - qⁿ)` have the same radius.
-/

set_option autoImplicit false

open Filter Topology Finset PowerSeries

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

section Algebra

variable {K : Type*} [CommRing K]

/-- `[n]_q = 1 + q + ⋯ + q^{n-1}`. -/
def bracket (q : K) (n : ℕ) : K := ∑ k ∈ range n, q ^ k

/-- `[n]_q! = [1]_q ⋯ [n]_q`. -/
def factorial (q : K) (n : ℕ) : K := ∏ k ∈ range n, bracket q (k + 1)

/-- `(q; q)_n = (1 - q) ⋯ (1 - qⁿ)`. -/
def poch (q : K) (n : ℕ) : K := ∏ k ∈ range n, (1 - q ^ (k + 1))

theorem one_sub_mul_bracket (q : K) (n : ℕ) : (1 - q) * bracket q n = 1 - q ^ n :=
  mul_neg_geom_sum q n

theorem factorial_succ (q : K) (n : ℕ) : factorial q (n + 1) = factorial q n * bracket q (n + 1) :=
  prod_range_succ _ _

theorem poch_succ (q : K) (n : ℕ) : poch q (n + 1) = poch q n * (1 - q ^ (n + 1)) :=
  prod_range_succ _ _

/-- `(1 - q)ⁿ [n]_q! = (q; q)_n`. -/
theorem one_sub_pow_mul_factorial (q : K) (n : ℕ) : (1 - q) ^ n * factorial q n = poch q n := by
  rw [factorial, poch, ← prod_congr rfl fun k _ => one_sub_mul_bracket q (k + 1), prod_mul_distrib,
    prod_const, card_range]

end Algebra

section Field

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- The coefficients of the `q`-exponential. -/
noncomputable def coeff (q : 𝕜) (n : ℕ) : 𝕜 := (factorial q n)⁻¹

theorem coeff_ratio {q : 𝕜} (h : ∀ n, factorial q n ≠ 0) (n : ℕ) :
    ‖coeff q (n + 1)‖ / ‖coeff q n‖ = ‖bracket q (n + 1)‖⁻¹ := by
  have h1 : ‖factorial q n‖ ≠ 0 := norm_ne_zero_iff.mpr (h n)
  rw [coeff, coeff, factorial_succ, mul_inv, norm_mul, norm_inv, norm_inv, mul_div_right_comm,
    div_self (inv_ne_zero h1), one_mul]

theorem factorial_ne_zero {q : 𝕜} (h : ∀ n, q ^ (n + 1) ≠ 1) (n : ℕ) : factorial q n ≠ 0 := by
  refine prod_ne_zero_iff.mpr fun k _ hk => h k ?_
  have := one_sub_mul_bracket q (k + 1)
  rw [hk, mul_zero] at this
  exact (sub_eq_zero.mp this.symm).symm

theorem pow_ne_one_of_one_lt {q : 𝕜} (hq : 1 < ‖q‖) (n : ℕ) : q ^ (n + 1) ≠ 1 := fun h => by
  have := one_lt_pow₀ hq n.succ_ne_zero
  rw [← norm_pow, h, norm_one] at this
  exact lt_irrefl _ this

theorem pow_ne_one_of_lt_one {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : q ^ (n + 1) ≠ 1 := fun h => by
  have := pow_lt_one₀ (norm_nonneg q) hq n.succ_ne_zero
  rw [← norm_pow, h, norm_one] at this
  exact lt_irrefl _ this

/-- For `1 < ‖q‖` the brackets tend to infinity. -/
theorem tendsto_norm_bracket {q : 𝕜} (hq : 1 < ‖q‖) :
    Tendsto (fun n => ‖bracket q (n + 1)‖) atTop atTop := by
  have h1 : Tendsto (fun n : ℕ => (‖q‖ ^ (n + 1) - 1) / ‖1 - q‖) atTop atTop := by
    refine Tendsto.atTop_div_const (norm_pos_iff.mpr fun h => ?_)
      (tendsto_atTop_add_const_right _ _
        ((tendsto_pow_atTop_atTop_of_one_lt hq).comp (tendsto_add_atTop_nat 1)))
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  refine tendsto_atTop_mono (fun n => ?_) h1
  refine div_le_of_le_mul₀ (norm_nonneg _) (norm_nonneg _) ?_
  rw [mul_comm, ← norm_mul, one_sub_mul_bracket, ← norm_pow, ← norm_one (α := 𝕜), norm_sub_rev]
  exact norm_sub_norm_le _ _

/-- **The series is entire for `1 < ‖q‖`.** -/
theorem radius_of_one_lt {q : 𝕜} (hq : 1 < ‖q‖) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = ⊤ := by
  have h := factorial_ne_zero (pow_ne_one_of_one_lt hq)
  refine FormalMultilinearSeries.ofScalars_radius_eq_top_of_tendsto 𝕜 _
    (Eventually.of_forall fun n => inv_ne_zero (h n)) ?_
  simp only [Nat.succ_eq_add_one, coeff_ratio h]
  exact (tendsto_norm_bracket hq).inv_tendsto_atTop

/-- **For `‖q‖ < 1` the radius is `‖1 - q‖⁻¹`.** -/
theorem radius_of_lt_one {q : 𝕜} (hq : ‖q‖ < 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = ((‖1 - q‖₊⁻¹ : ℝ≥0) : ℝ≥0∞) := by
  have h := factorial_ne_zero (pow_ne_one_of_lt_one hq)
  have h1 : (1 : 𝕜) - q ≠ 0 := fun h => by
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  refine FormalMultilinearSeries.ofScalars_radius_eq_inv_of_tendsto 𝕜 _ (nnnorm_ne_zero_iff.mpr h1) ?_
  simp only [Nat.succ_eq_add_one, coeff_ratio h]
  have h2 : Tendsto (fun n => bracket q (n + 1)) atTop (𝓝 (1 - q)⁻¹) := by
    have h3 : Tendsto (fun n : ℕ => (1 - q)⁻¹ * (1 - q ^ (n + 1))) atTop (𝓝 ((1 - q)⁻¹ * (1 - 0))) :=
      ((tendsto_const_nhds.sub ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).comp
        (tendsto_add_atTop_nat 1))).const_mul _)
    rw [sub_zero, mul_one] at h3
    refine h3.congr fun n => ?_
    rw [← one_sub_mul_bracket, inv_mul_cancel_left₀ h1]
  have h4 := h2.norm.inv₀ (norm_ne_zero_iff.mpr (inv_ne_zero h1))
  rwa [norm_inv, inv_inv] at h4

end Field

/-! ## The formal identities -/

section Formal

variable {K : Type*} [Field K] (q : K)

/-- `C = ∑ xⁿ / (q; q)_n`. -/
noncomputable def cSer : K⟦X⟧ := PowerSeries.mk fun n => (poch q n)⁻¹

/-- `D = ∑ (-1)ⁿ q^{n(n-1)/2} xⁿ / (q; q)_n`. -/
noncomputable def dSer : K⟦X⟧ :=
  PowerSeries.mk fun n => (-1) ^ n * q ^ (n * (n - 1) / 2) * (poch q n)⁻¹

variable {q} (hq : ∀ n, q ^ (n + 1) ≠ 1)

include hq

theorem poch_ne_zero (n : ℕ) : poch q n ≠ 0 :=
  prod_ne_zero_iff.mpr fun k _ h => hq k (sub_eq_zero.mp h).symm

theorem inv_poch_succ (n : ℕ) : (1 - q ^ (n + 1)) * (poch q (n + 1))⁻¹ = (poch q n)⁻¹ := by
  have h : 1 - q ^ (n + 1) ≠ 0 := fun h => hq n (sub_eq_zero.mp h).symm
  rw [poch_succ, mul_inv, mul_left_comm, mul_inv_cancel₀ h, mul_one]

theorem cSer_eq : (1 - X) * cSer q = rescale q (cSer q) := by
  ext n
  rw [sub_mul, one_mul, map_sub, coeff_rescale]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, cSer, coeff_mk, coeff_mk, ← inv_poch_succ hq n]
    ring

omit hq in
theorem tri_succ (n : ℕ) : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
  rw [← Nat.choose_two_right, ← Nat.choose_two_right, Nat.choose_succ_succ' n 1, Nat.choose_one_right,
    add_comm]

theorem dSer_eq : dSer q = (1 - X) * rescale q (dSer q) := by
  ext n
  rw [sub_mul, one_mul, map_sub, coeff_rescale]
  cases n with
  | zero => simp
  | succ n =>
    rw [coeff_succ_X_mul, coeff_rescale, dSer, coeff_mk, coeff_mk, ← inv_poch_succ hq n,
      tri_succ n, pow_succ (-1 : K), pow_add q (n * (n - 1) / 2)]
    ring

/-- A series fixed by `x ↦ q x` is constant. -/
theorem coeff_eq_zero_of_rescale {F : K⟦X⟧} (hF : rescale q F = F) (n : ℕ) :
    PowerSeries.coeff (n + 1) F = 0 := by
  have h := congrArg (PowerSeries.coeff (n + 1)) hF
  rw [coeff_rescale] at h
  have h1 : (q ^ (n + 1) - 1) * PowerSeries.coeff (n + 1) F = 0 := by rw [sub_mul, h]; ring
  exact (mul_eq_zero.mp h1).resolve_left (sub_ne_zero.mpr (hq n))

theorem cSer_mul_dSer : cSer q * dSer q = 1 := by
  have h : rescale q (cSer q * dSer q) = cSer q * dSer q := by
    rw [map_mul, ← cSer_eq hq]
    conv_rhs => rw [dSer_eq hq]
    ring
  ext n
  cases n with
  | zero => simp [cSer, dSer, poch]
  | succ n => rw [coeff_eq_zero_of_rescale hq h n, coeff_one, if_neg n.succ_ne_zero]

/-- `x C' · D = ∑_{n ≥ 1} xⁿ / (1 - qⁿ)`. -/
theorem log_deriv (n : ℕ) :
    PowerSeries.coeff n (PowerSeries.mk (fun n => (n : K) * (poch q n)⁻¹) * dSer q) = (1 - q ^ n)⁻¹ := by
  set T : K⟦X⟧ := PowerSeries.mk fun n => (n : K) * (poch q n)⁻¹ with hT
  have h1 : rescale q T = (1 - X) * T - X * cSer q := by
    ext n
    rw [coeff_rescale, sub_mul, one_mul, map_sub, map_sub]
    cases n with
    | zero => simp [hT]
    | succ n =>
      rw [coeff_succ_X_mul, coeff_succ_X_mul, hT, cSer, coeff_mk, coeff_mk, coeff_mk, ← inv_poch_succ hq n]
      push_cast
      ring
  have h2 : (1 - X) * (T * dSer q - rescale q (T * dSer q)) = X := by
    have h3 : (1 - X) * rescale q (T * dSer q) = ((1 - X) * T - X * cSer q) * dSer q := by
      rw [map_mul, h1]
      conv_rhs => rw [dSer_eq hq]
      ring
    rw [mul_sub, h3]
    linear_combination X * cSer_mul_dSer hq
  have h3 : T * dSer q - rescale q (T * dSer q) = X * PowerSeries.mk fun _ => (1 : K) := by
    have h4 : (1 - X : K⟦X⟧) * PowerSeries.mk (fun _ => (1 : K)) = 1 := by
      rw [mul_comm]; exact PowerSeries.mk_one_mul_one_sub_eq_one K
    calc _ = ((1 - X : K⟦X⟧) * PowerSeries.mk (fun _ => (1 : K))) * (T * dSer q - rescale q (T * dSer q)) := by
            rw [h4, one_mul]
      _ = PowerSeries.mk (fun _ => (1 : K)) * ((1 - X) * (T * dSer q - rescale q (T * dSer q))) := by ring
      _ = _ := by rw [h2, mul_comm]
  cases n with
  | zero => simp [hT]
  | succ n =>
    have h4 := congrArg (PowerSeries.coeff (n + 1)) h3
    rw [map_sub, coeff_rescale, coeff_succ_X_mul, coeff_mk] at h4
    have h5 : 1 - q ^ (n + 1) ≠ 0 := fun h => hq n (sub_eq_zero.mp h).symm
    refine eq_inv_of_mul_eq_one_left ?_
    linear_combination h4

/-- `n / (q; q)_n = ∑_{k + j = n} 1 / (1 - q^k) · 1 / (q; q)_j`, the term `k = 0` being zero. -/
theorem nat_mul_inv_poch (n : ℕ) :
    (n : K) * (poch q n)⁻¹ = ∑ p ∈ antidiagonal n, (1 - q ^ p.1)⁻¹ * (poch q p.2)⁻¹ := by
  have h : PowerSeries.mk (fun n => (n : K) * (poch q n)⁻¹)
      = PowerSeries.mk (fun n => (1 - q ^ n)⁻¹) * cSer q := by
    have h1 : PowerSeries.mk (fun n => (n : K) * (poch q n)⁻¹) * dSer q
        = PowerSeries.mk (fun n => (1 - q ^ n)⁻¹) := by
      ext n
      rw [log_deriv hq, coeff_mk]
    rw [← h1, mul_assoc, mul_comm (dSer q), cSer_mul_dSer hq, mul_one]
  have h2 := congrArg (PowerSeries.coeff n) h
  rw [coeff_mk, coeff_mul] at h2
  simpa only [coeff_mk, cSer] using h2

end Formal

/-! ## The unit circle -/

/-- A sequence with `n aₙ ≤ ∑_{k + j = n} b_k a_j`, `b_0 = 0` and `∑ b_k` finite is bounded. -/
theorem bounded_of_recursion {a b : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n) (hb : ∀ n, 0 ≤ b n) (hb0 : b 0 = 0)
    (hs : Summable b) (h : ∀ n : ℕ, (n : ℝ) * a n ≤ ∑ p ∈ antidiagonal n, b p.1 * a p.2) :
    ∃ C, ∀ n, a n ≤ C := by
  obtain ⟨N, hN⟩ := exists_nat_ge (∑' k, b k)
  set C := ∑ k ∈ range (N + 1), a k with hC
  have hC0 : 0 ≤ C := sum_nonneg fun k _ => ha k
  refine ⟨C, fun n => ?_⟩
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n (N + 1) with hn | hn
    · exact single_le_sum (fun k _ => ha k) (mem_range.mpr hn)
    · have hn0 : (0 : ℝ) < n := by exact_mod_cast (Nat.succ_pos N).trans_le hn
      have h1 : ∑ p ∈ antidiagonal n, b p.1 * a p.2 ≤ ∑ p ∈ antidiagonal n, b p.1 * C := by
        refine sum_le_sum fun p hp => ?_
        rcases Nat.eq_zero_or_pos p.1 with h0 | h0
        · rw [h0, hb0, zero_mul, zero_mul]
        · have := mem_antidiagonal.mp hp
          exact mul_le_mul_of_nonneg_left (ih p.2 (by omega)) (hb _)
      have h2 : ∑ p ∈ antidiagonal n, b p.1 * C ≤ n * C := by
        rw [← sum_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
        refine mul_le_mul_of_nonneg_right ?_ hC0
        exact ((hs.sum_le_tsum _ fun k _ => hb k).trans hN).trans (by exact_mod_cast (by omega : N ≤ n))
      exact le_of_mul_le_mul_left ((h n).trans (h1.trans h2)) hn0

section Circle

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem norm_ofScalars (c : ℕ → 𝕜) (n : ℕ) : ‖FormalMultilinearSeries.ofScalars 𝕜 c n‖ = ‖c n‖ :=
  FormalMultilinearSeries.ofScalars_norm 𝕜 c n

/-- On the unit circle the series `∑ xⁿ / (q; q)_n` and `∑ xⁿ / (1 - qⁿ)` have the same radius. -/
theorem radius_cSer (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => (poch q n)⁻¹).radius
      = (FormalMultilinearSeries.ofScalars 𝕜 fun n => (1 - q ^ n)⁻¹).radius := by
  refine le_antisymm (ENNReal.le_of_forall_nnreal_lt fun r hr => ?_)
    (ENNReal.le_of_forall_nnreal_lt fun r hr => ?_)
  · obtain ⟨r', hr1, hr2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hr
    have hrr : (r : ℝ) < r' := by exact_mod_cast hr1
    have hr'0 : (0 : ℝ) < r' := r.coe_nonneg.trans_lt hrr
    obtain ⟨C, hC, h1⟩ := FormalMultilinearSeries.norm_mul_pow_le_of_lt_radius _ hr2
    simp only [norm_ofScalars] at h1
    have h2 : ∀ n, ‖(poch q n)⁻¹‖ * (r : ℝ) ^ n ≤ C * ((r : ℝ) / r') ^ n := fun n => by
      have h3 : (r : ℝ) ^ n = (r' : ℝ) ^ n * ((r : ℝ) / r') ^ n := by
        rw [← mul_pow, mul_div_cancel₀ _ hr'0.ne']
      rw [h3, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right (h1 n) (by positivity)
    have h3 : (r : ℝ) / r' < 1 := (div_lt_one hr'0).mpr hrr
    have h4 : Summable fun n : ℕ => (n : ℝ) * (C * ((r : ℝ) / r') ^ n) := by
      have := (summable_pow_mul_geometric_of_norm_lt_one 1
        (r := (r : ℝ) / r') (by rwa [Real.norm_of_nonneg (by positivity)])).mul_left C
      refine this.congr fun n => ?_
      rw [pow_one]; ring
    refine FormalMultilinearSeries.le_radius_of_bound _
      ((∑' n : ℕ, (n : ℝ) * (C * ((r : ℝ) / r') ^ n)) * C) fun n => ?_
    rw [norm_ofScalars, ← log_deriv hq n, PowerSeries.coeff_mul]
    refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans ?_
    rw [sum_mul]
    have h5 : ∀ p ∈ antidiagonal n, ‖PowerSeries.coeff p.1 (PowerSeries.mk fun n => (n : 𝕜) * (poch q n)⁻¹)
        * PowerSeries.coeff p.2 (dSer q)‖ * (r : ℝ) ^ n ≤ (p.1 : ℝ) * (C * ((r : ℝ) / r') ^ p.1) * C := by
      intro p hp
      rw [dSer, coeff_mk, coeff_mk, ← mem_antidiagonal.mp hp]
      simp only [norm_mul, norm_pow, norm_neg, norm_one, one_pow, hq1, one_mul, RCLike.norm_natCast]
      have h6 : ‖(poch q p.2)⁻¹‖ * (r : ℝ) ^ p.2 ≤ C := (h2 p.2).trans
        (mul_le_of_le_one_right hC.le (pow_le_one₀ (by positivity) h3.le))
      calc _ = (p.1 : ℝ) * (‖(poch q p.1)⁻¹‖ * (r : ℝ) ^ p.1) * (‖(poch q p.2)⁻¹‖ * (r : ℝ) ^ p.2) := by
              rw [pow_add]; ring
        _ ≤ _ := mul_le_mul (mul_le_mul_of_nonneg_left (h2 p.1) (Nat.cast_nonneg _)) h6
              (by positivity) (by positivity)
    refine (sum_le_sum h5).trans ?_
    rw [← sum_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    exact mul_le_mul_of_nonneg_right (h4.sum_le_tsum _ fun k _ => by positivity) hC.le
  · have h1 := FormalMultilinearSeries.summable_norm_mul_pow _ hr
    simp only [norm_ofScalars] at h1
    obtain ⟨C, hC⟩ := bounded_of_recursion (a := fun n => ‖(poch q n)⁻¹‖ * (r : ℝ) ^ n)
      (fun n => by positivity) (fun n => by positivity) (by simp) h1 (fun n => by
        have h2 := congrArg norm (nat_mul_inv_poch hq n)
        rw [norm_mul, RCLike.norm_natCast] at h2
        rw [← mul_assoc, h2]
        refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans ?_
        rw [sum_mul]
        refine le_of_eq (sum_congr rfl fun p hp => ?_)
        rw [← mem_antidiagonal.mp hp, norm_mul, pow_add]
        ring)
    exact FormalMultilinearSeries.le_radius_of_bound _ C fun n => by
      rw [norm_ofScalars]; exact hC n

end Circle

end MathlibExt.QExponential
