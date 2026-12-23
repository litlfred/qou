/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.QExponentialRadius
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.Complex.Exponential

/-!
# The `q`-exponential in every regime of `q`

* `radius_of_norm_eq_one` : for `‖q‖ = 1`, `q` not a root of unity, the radius of `exp_q` is
  `liminf ‖1 - qⁿ‖^{1/n} / ‖1 - q‖`.
* `radius_of_diophantine`, `exists_radius_eq_zero` : the value is `‖1 - q‖⁻¹` for a Diophantine
  angle, and `0` for some irrational angle.
* `factorial_asymptotic` : for `‖q‖ < 1`, `[n]_q! (1 - q)ⁿ = (q; q)_∞ + O(qⁿ)` and `(q; q)_∞ ≠ 0`.
* `factorial_inversion`, `tendsto_factorial_div` : `[n]_q! = q^{n(n-1)/2} [n]_{1/q}!`, and the quotient
  `[n]_q! / q^{n(n-1)/2}` tends to `1` as `q → ∞`.
* `order_zero` : for `1 < ‖q‖`, `∑ ‖xⁿ / [n]_q!‖ ≤ C exp (‖x‖^ε)` for every `ε > 0`.
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

/-! ## The unit circle -/

section Circle

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

theorem radius_scale_le (c : ℕ → 𝕜) {s : 𝕜} (hs : s ≠ 0) :
    (FormalMultilinearSeries.ofScalars 𝕜 c).radius
      ≤ (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius * (‖s‖₊ : ℝ≥0∞) := by
  refine ENNReal.le_of_forall_nnreal_lt fun r hr => ?_
  obtain ⟨C, -, h1⟩ := FormalMultilinearSeries.norm_mul_pow_le_of_lt_radius _ hr
  have hs0 : ‖s‖₊ ≠ 0 := nnnorm_ne_zero_iff.mpr hs
  have h2 : ((r / ‖s‖₊ : ℝ≥0) : ℝ≥0∞) ≤ (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius := by
    refine FormalMultilinearSeries.le_radius_of_bound _ C fun n => ?_
    refine le_trans (le_of_eq ?_) (h1 n)
    rw [norm_ofScalars, norm_ofScalars, norm_mul, norm_pow, NNReal.coe_div, coe_nnnorm, div_pow]
    have : ‖s‖ ^ n ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.mpr hs)
    calc _ = (‖s‖ ^ n * (‖s‖ ^ n)⁻¹) * (‖c n‖ * (r : ℝ) ^ n) := by rw [div_eq_mul_inv]; ring
      _ = _ := by rw [mul_inv_cancel₀ this, one_mul]
  calc (r : ℝ≥0∞) = ((r / ‖s‖₊ : ℝ≥0) : ℝ≥0∞) * (‖s‖₊ : ℝ≥0∞) := by
        rw [← ENNReal.coe_mul, div_mul_cancel₀ _ hs0]
    _ ≤ _ := by gcongr

theorem radius_scale (c : ℕ → 𝕜) {s : 𝕜} (hs : s ≠ 0) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => s ^ n * c n).radius
      = (FormalMultilinearSeries.ofScalars 𝕜 c).radius / (‖s‖₊ : ℝ≥0∞) := by
  have hs0 : (‖s‖₊ : ℝ≥0∞) ≠ 0 := by simpa using hs
  refine le_antisymm ?_ (ENNReal.div_le_of_le_mul (radius_scale_le c hs))
  have h1 := radius_scale_le (fun n => s ^ n * c n) (inv_ne_zero hs)
  have h2 : (fun n => s⁻¹ ^ n * (s ^ n * c n)) = c := by
    funext n
    rw [← mul_assoc, ← mul_pow, inv_mul_cancel₀ hs, one_pow, one_mul]
  rwa [h2, nnnorm_inv, ENNReal.coe_inv (by simpa using hs), ← div_eq_mul_inv] at h1

theorem radius_inv_one_sub (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 fun n => (1 - q ^ n)⁻¹).radius
      = liminf (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop := by
  rw [FormalMultilinearSeries.radius_eq_liminf]
  congr 1
  funext n
  have h : ‖FormalMultilinearSeries.ofScalars 𝕜 (fun n => (1 - q ^ n)⁻¹) n‖₊ = ‖1 - q ^ n‖₊⁻¹ := by
    rw [← nnnorm_inv]; exact NNReal.eq (norm_ofScalars _ n)
  have h1 : ‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) ≠ 0 := by
    cases n with
    | zero => simp
    | succ n =>
      exact (NNReal.rpow_pos (nnnorm_pos.mpr (sub_ne_zero.mpr (hq n).symm))).ne'
  rw [h, NNReal.inv_rpow, ENNReal.coe_inv h1, one_div, inv_inv]

theorem coeff_eq (hq : q ≠ 1) (n : ℕ) : coeff q n = (1 - q) ^ n * (poch q n)⁻¹ := by
  have h : (1 - q) ^ n ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr hq.symm)
  rw [coeff, ← one_sub_pow_mul_factorial, mul_inv, mul_inv_cancel_left₀ h]

/-- **The radius on the unit circle.** -/
theorem radius_of_norm_eq_one (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius
      = liminf (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop
        / (‖1 - q‖₊ : ℝ≥0∞) := by
  have h1 : q ≠ 1 := by simpa using hq 0
  rw [show coeff q = fun n => (1 - q) ^ n * (poch q n)⁻¹ from funext (coeff_eq h1),
    radius_scale _ (sub_ne_zero.mpr h1.symm), radius_cSer hq1 hq, radius_inv_one_sub hq]

theorem tendsto_const_root {c : ℝ} (hc : 0 < c) :
    Tendsto (fun n : ℕ => c ^ (1 / (n : ℝ))) atTop (𝓝 1) := by
  have h := (Real.continuousAt_const_rpow hc.ne' (b := 0)).tendsto.comp
    tendsto_one_div_atTop_nhds_zero_nat
  rwa [Real.rpow_zero] at h

theorem norm_one_sub_pow_le (hq1 : ‖q‖ = 1) (n : ℕ) : ‖1 - q ^ n‖ ≤ 2 := by
  refine (norm_sub_le _ _).trans (le_of_eq ?_)
  rw [norm_one, norm_pow, hq1, one_pow]; norm_num

/-- **Diophantine case.** If `‖1 - qⁿ‖ ≥ c n^{-τ}` for all `n ≥ 1`, the radius is `‖1 - q‖⁻¹`. -/
theorem radius_of_diophantine (hq1 : ‖q‖ = 1) {c τ : ℝ} (hc : 0 < c)
    (h : ∀ n : ℕ, 1 ≤ n → c * (n : ℝ) ^ (-τ) ≤ ‖1 - q ^ n‖) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = (‖1 - q‖₊ : ℝ≥0∞)⁻¹ := by
  have hq : ∀ n, q ^ (n + 1) ≠ 1 := fun n hn => by
    have h1 := h (n + 1) (by omega)
    rw [hn, sub_self, norm_zero] at h1
    exact absurd h1 (not_le.mpr (by positivity))
  have h1 : Tendsto (fun n : ℕ => ‖1 - q ^ n‖ ^ (1 / (n : ℝ))) atTop (𝓝 1) := by
    have h2 : Tendsto (fun n : ℕ => c ^ (1 / (n : ℝ)) * (n : ℝ) ^ ((-τ) / (1 * n + 0))) atTop (𝓝 (1 * 1)) :=
      (tendsto_const_root hc).mul
        ((tendsto_rpow_div_mul_add (-τ) 1 0 zero_ne_one).comp tendsto_natCast_atTop_atTop)
    rw [one_mul] at h2
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h2 (tendsto_const_root two_pos) ?_ ?_
    · filter_upwards [eventually_ge_atTop 1] with n hn
      have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
      refine le_trans (le_of_eq ?_) (Real.rpow_le_rpow (by positivity) (h n hn) (by positivity))
      rw [Real.mul_rpow hc.le (by positivity), ← Real.rpow_mul hn0.le]
      congr 2
      rw [one_mul, add_zero, mul_one_div]
    · exact Eventually.of_forall fun n =>
        Real.rpow_le_rpow (norm_nonneg _) (norm_one_sub_pow_le hq1 n) (by positivity)
  have h3 : Tendsto (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop (𝓝 ((1 : ℝ≥0) : ℝ≥0∞)) := by
    refine ENNReal.tendsto_coe.mpr (NNReal.tendsto_coe.mp ?_)
    simpa only [NNReal.coe_rpow, coe_nnnorm, NNReal.coe_one] using h1
  rw [radius_of_norm_eq_one hq1 hq, h3.liminf_eq, ENNReal.coe_one, one_div]

/-- On the unit circle the radius is at most `‖1 - q‖⁻¹`. -/
theorem radius_le (hq1 : ‖q‖ = 1) (hq : ∀ n, q ^ (n + 1) ≠ 1) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius ≤ (‖1 - q‖₊ : ℝ≥0∞)⁻¹ := by
  have h3 : Tendsto (fun n : ℕ => (((2 : ℝ≥0) ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop (𝓝 ((1 : ℝ≥0) : ℝ≥0∞)) := by
    refine ENNReal.tendsto_coe.mpr (NNReal.tendsto_coe.mp ?_)
    simpa only [NNReal.coe_rpow, NNReal.coe_ofNat, NNReal.coe_one] using tendsto_const_root two_pos
  rw [radius_of_norm_eq_one hq1 hq, ← one_div]
  gcongr
  rw [← ENNReal.coe_one, ← h3.liminf_eq]
  refine liminf_le_liminf (Eventually.of_forall fun n => ?_)
  refine ENNReal.coe_le_coe.mpr (NNReal.rpow_le_rpow ?_ (by positivity))
  exact_mod_cast norm_one_sub_pow_le hq1 n

end Circle

/-! ## Angles -/

section Angle

/-- `e^{2 π i θ}`. -/
noncomputable def ee (θ : ℝ) : ℂ := Complex.exp ((2 * Real.pi * θ : ℝ) * Complex.I)

theorem norm_ee (θ : ℝ) : ‖ee θ‖ = 1 := Complex.norm_exp_ofReal_mul_I _

theorem ee_pow (θ : ℝ) (n : ℕ) : ee θ ^ n = ee (n * θ) := by
  rw [ee, ee, ← Complex.exp_nat_mul]
  congr 1
  push_cast
  ring

theorem norm_one_sub_ee (θ : ℝ) (m : ℤ) : ‖1 - ee θ‖ = 2 * |Real.sin (Real.pi * (θ - m))| := by
  have h1 : 1 - ee θ = -2 * Complex.I * Complex.sin ((Real.pi * θ : ℝ) : ℂ)
      * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) := by
    have h2 : Complex.exp (-((Real.pi * θ : ℝ) : ℂ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) = 1 := by
      rw [← Complex.exp_add, neg_mul, neg_add_cancel, Complex.exp_zero]
    have h3 : ee θ = Complex.exp ((Real.pi * θ : ℝ) * Complex.I) * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) := by
      rw [ee, ← Complex.exp_add]
      congr 1
      push_cast
      ring
    rw [h3, Complex.sin]
    linear_combination -h2 + (Complex.exp (-((Real.pi * θ : ℝ) : ℂ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I) - Complex.exp ((Real.pi * θ : ℝ) * Complex.I)
        * Complex.exp ((Real.pi * θ : ℝ) * Complex.I)) * Complex.I_sq
  rw [h1, norm_mul, norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_I, norm_neg,
    Complex.norm_ofNat, mul_one, mul_one, ← Complex.ofReal_sin, Complex.norm_real, Real.norm_eq_abs]
  rw [mul_sub, mul_comm Real.pi (m : ℝ), Real.sin_sub_int_mul_pi, abs_mul,
    show |(-1 : ℝ) ^ m| = 1 by rw [← Real.norm_eq_abs, norm_zpow, norm_neg, norm_one, one_zpow], one_mul]

theorem norm_one_sub_ee_le (θ : ℝ) (m : ℤ) : ‖1 - ee θ‖ ≤ 2 * Real.pi * |θ - m| := by
  rw [norm_one_sub_ee θ m, mul_assoc, ← abs_of_pos Real.pi_pos, ← abs_mul, abs_of_pos Real.pi_pos]
  exact mul_le_mul_of_nonneg_left Real.abs_sin_le_abs two_pos.le

theorem le_norm_one_sub_ee (θ : ℝ) : 4 * |θ - round θ| ≤ ‖1 - ee θ‖ := by
  rw [norm_one_sub_ee θ (round θ)]
  have h1 : |Real.pi * (θ - round θ)| ≤ Real.pi / 2 := by
    rw [abs_mul, abs_of_pos Real.pi_pos]
    have := mul_le_mul_of_nonneg_left (abs_sub_round θ) Real.pi_pos.le
    linarith
  have h2 := Real.mul_abs_le_abs_sin h1
  rw [abs_mul, abs_of_pos Real.pi_pos, ← mul_assoc, div_mul_cancel₀ _ Real.pi_pos.ne'] at h2
  linarith

/-- **Diophantine angles.** If `|n θ - m| ≥ c n^{-τ}` for all integers `n ≥ 1` and `m`, the
`q`-exponential at `q = e^{2 π i θ}` has radius `‖1 - q‖⁻¹`. -/
theorem radius_of_diophantine_angle {θ c τ : ℝ} (hc : 0 < c)
    (h : ∀ n : ℕ, 1 ≤ n → ∀ m : ℤ, c * (n : ℝ) ^ (-τ) ≤ |n * θ - m|) :
    (FormalMultilinearSeries.ofScalars ℂ (coeff (ee θ))).radius = (‖1 - ee θ‖₊ : ℝ≥0∞)⁻¹ := by
  refine radius_of_diophantine (norm_ee θ) (c := 4 * c) (τ := τ) (by positivity) fun n hn => ?_
  rw [ee_pow, mul_assoc]
  exact (mul_le_mul_of_nonneg_left (h n hn _) (by norm_num)).trans (le_norm_one_sub_ee _)

theorem ee_pow_ne_one {θ : ℝ} (hθ : Irrational θ) (n : ℕ) : ee θ ^ (n + 1) ≠ 1 := fun h => by
  have h1 := le_norm_one_sub_ee ((n + 1 : ℕ) * θ)
  rw [← ee_pow, h, sub_self, norm_zero] at h1
  have h2 : ((n + 1 : ℕ) : ℝ) * θ = (round (((n + 1 : ℕ) : ℝ) * θ) : ℤ) :=
    sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm (by linarith) (abs_nonneg _)))
  exact (hθ.natCast_mul n.succ_ne_zero).ne_int _ h2

/-- **Liouville angles.** For some irrational `θ` the `q`-exponential at `q = e^{2 π i θ}` has radius
`0`; the set of these `θ` is dense. -/
theorem dense_radius_eq_zero :
    Dense {θ : ℝ | Irrational θ ∧ (FormalMultilinearSeries.ofScalars ℂ (coeff (ee θ))).radius = 0} := by
  let U : ℕ → Set ℝ := fun N => ⋃ n : ℕ, ⋃ _ : N + 1 ≤ n, ⋃ m : ℤ,
    {θ : ℝ | |n * θ - m| < (1 / ((N : ℝ) + 1)) ^ n}
  have hUo : ∀ N, IsOpen (U N) := fun N => isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_iUnion fun m =>
    isOpen_Iio.preimage (by fun_prop : Continuous fun θ : ℝ => |(n : ℝ) * θ - m|)
  have hUd : ∀ N, Dense (U N) := fun N => by
    refine Rat.denseRange_cast.mono ?_
    rintro _ ⟨r, rfl⟩
    refine Set.mem_iUnion.mpr ⟨r.den * (N + 1), Set.mem_iUnion.mpr ⟨?_, Set.mem_iUnion.mpr
      ⟨r.num * (N + 1), ?_⟩⟩⟩
    · exact Nat.le_mul_of_pos_left _ r.den_pos
    · have h1 : ((r.den : ℝ)) * (r : ℝ) = r.num := by exact_mod_cast Rat.den_mul_eq_num r
      have h2 : ((r.den * (N + 1) : ℕ) : ℝ) * (r : ℝ) - ((r.num * (N + 1) : ℤ) : ℝ) = 0 := by
        push_cast
        linear_combination ((N : ℝ) + 1) * h1
      change |((r.den * (N + 1) : ℕ) : ℝ) * (r : ℝ) - ((r.num * (N + 1) : ℤ) : ℝ)| < _
      rw [h2, abs_zero]
      positivity
  have hd : Dense ((⋂ N, U N) ∩ {x : ℝ | Irrational x}) :=
    (dense_iInter_of_isOpen_nat hUo hUd).inter_of_Gδ (IsGδ.iInter_of_isOpen hUo) IsGδ.setOf_irrational
      dense_irrational
  refine hd.mono ?_
  rintro θ ⟨hθU, hθ⟩
  refine ⟨hθ, ?_⟩
  have hroot := ee_pow_ne_one hθ
  rw [radius_of_norm_eq_one (norm_ee θ) hroot, ENNReal.div_eq_zero_iff]
  left
  refine le_antisymm (ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_) (zero_le _)
  rw [zero_add]
  refine liminf_le_of_frequently_le' (frequently_atTop.mpr fun K => ?_)
  obtain ⟨N0, hN0⟩ := exists_nat_ge (2 * Real.pi / ε)
  obtain ⟨n, hn, m, hm⟩ : ∃ n : ℕ, max K N0 + 1 ≤ n ∧ ∃ m : ℤ,
      |n * θ - m| < (1 / (((max K N0 : ℕ) : ℝ) + 1)) ^ n := by
    simpa [U] using Set.mem_iInter.mp hθU (max K N0)
  have hn0 : n ≠ 0 := by omega
  refine ⟨n, by omega, ENNReal.coe_le_coe.mpr (NNReal.coe_le_coe.mp ?_)⟩
  rw [NNReal.coe_rpow, coe_nnnorm, ee_pow]
  set t : ℝ := 1 / (((max K N0 : ℕ) : ℝ) + 1) with ht
  have ht0 : 0 < t := by positivity
  have hp : (1 : ℝ) ≤ 2 * Real.pi := by linarith [Real.two_le_pi]
  have h1 : ‖1 - ee (n * θ)‖ ≤ (2 * Real.pi * t) ^ n := by
    refine (norm_one_sub_ee_le _ m).trans ?_
    rw [mul_pow]
    exact mul_le_mul (le_self_pow₀ hp hn0) hm.le (abs_nonneg _) (by positivity)
  refine (Real.rpow_le_rpow (norm_nonneg _) h1 (by positivity)).trans ?_
  rw [one_div, Real.pow_rpow_inv_natCast (by positivity) hn0, ht, mul_one_div,
    div_le_iff₀ (by positivity)]
  have hε' : (0 : ℝ) < ε := hε
  have h2 : 2 * Real.pi ≤ N0 * ε := (div_le_iff₀ hε').mp hN0
  have h3 : (N0 : ℝ) ≤ ((max K N0 : ℕ) : ℝ) := by exact_mod_cast le_max_right _ _
  nlinarith

end Angle

/-! ## Asymptotics of the factorial -/

section Asymptotic

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]

/-- **`‖q‖ < 1`.** `(1 - q)ⁿ [n]_q!` converges to a nonzero limit `(q; q)_∞`, with error `O(‖q‖ⁿ)`. -/
theorem factorial_asymptotic [CompleteSpace 𝕜] {q : 𝕜} (hq : ‖q‖ < 1) :
    ∏' k : ℕ, (1 - q ^ (k + 1)) ≠ 0 ∧ ∃ C, ∀ n,
      ‖(1 - q) ^ n * factorial q n - ∏' k : ℕ, (1 - q ^ (k + 1))‖ ≤ C * ‖q‖ ^ n := by
  have hs : Summable fun k : ℕ => ‖-q ^ (k + 1)‖ := by
    simp only [norm_neg, norm_pow]
    exact (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (norm_nonneg _) hq)
  simp only [sub_eq_add_neg (1 : 𝕜) (q ^ _)]
  refine ⟨tprod_one_add_ne_zero_of_summable (fun k => ?_) hs, ?_⟩
  · rw [← sub_eq_add_neg]
    exact sub_ne_zero.mpr (pow_ne_one_of_lt_one hq k).symm
  have hl : Tendsto (poch q) atTop (𝓝 (∏' k : ℕ, (1 + -q ^ (k + 1)))) := by
    have := (multipliable_one_add_of_summable hs).hasProd.tendsto_prod_nat
    refine this.congr fun n => prod_congr rfl fun k _ => (sub_eq_add_neg _ _).symm
  obtain ⟨B, hB⟩ := hl.norm.bddAbove_range
  have h1 : ∀ n, dist (poch q n) (poch q (n + 1)) ≤ B * ‖q‖ * ‖q‖ ^ n := fun n => by
    have h2 : ‖poch q n‖ ≤ B := hB ⟨n, rfl⟩
    rw [dist_eq_norm, poch_succ, show poch q n - poch q n * (1 - q ^ (n + 1)) = poch q n * q ^ (n + 1) by ring,
      norm_mul, norm_pow, pow_succ']
    calc _ ≤ B * (‖q‖ * ‖q‖ ^ n) := mul_le_mul_of_nonneg_right h2 (by positivity)
      _ = _ := by ring
  refine ⟨B * ‖q‖ / (1 - ‖q‖), fun n => ?_⟩
  rw [one_sub_pow_mul_factorial, ← dist_eq_norm]
  refine (dist_le_of_le_geometric_of_tendsto _ _ hq h1 hl n).trans (le_of_eq ?_)
  ring

theorem bracket_inversion {K : Type*} [CommRing K] {q p : K} (h : q * p = 1) (n : ℕ) :
    bracket q (n + 1) = q ^ n * bracket p (n + 1) := by
  rw [bracket, bracket, ← sum_range_reflect, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hk)
  rw [show n + 1 - 1 - k = n - k by omega]
  conv_rhs => rw [← Nat.sub_add_cancel hk', pow_add, mul_assoc, ← mul_pow, h, one_pow, mul_one]

/-- `[n]_q! = q^{n(n-1)/2} [n]_{1/q}!`, over any commutative ring. -/
theorem factorial_inversion {K : Type*} [CommRing K] {q p : K} (h : q * p = 1) (n : ℕ) :
    factorial q n = q ^ (n * (n - 1) / 2) * factorial p n := by
  induction n with
  | zero => simp [factorial]
  | succ n ih =>
    rw [factorial_succ, factorial_succ, ih, bracket_inversion h, tri_succ, pow_add]
    ring

/-- `[n]_q! / q^{n(n-1)/2} → 1` as `q → ∞`. -/
theorem tendsto_factorial_div (n : ℕ) :
    Tendsto (fun q : ℝ => factorial q n / q ^ (n * (n - 1) / 2)) atTop (𝓝 1) := by
  have hc : Continuous fun p : ℝ => factorial p n := by
    unfold factorial bracket
    fun_prop
  have h0 : factorial (0 : ℝ) n = 1 :=
    prod_eq_one fun k _ => by rw [bracket, sum_range_succ']; simp
  have h1 := (hc.tendsto 0).comp tendsto_inv_atTop_zero
  rw [h0] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with q hq
  rw [Function.comp_apply, factorial_inversion (mul_inv_cancel₀ hq.ne'), mul_div_assoc,
    mul_div_cancel₀ _ (pow_pos hq _).ne']

/-- For `1 < ‖q‖` the coefficients of the `q`-exponential beat every `(m n)!`. -/
theorem summable_factorial_mul_coeff {q : 𝕜} (hq : 1 < ‖q‖) (m : ℕ) :
    Summable fun n => ((m * n).factorial : ℝ) * ‖coeff q n‖ := by
  have hne := factorial_ne_zero (pow_ne_one_of_one_lt hq)
  have hc : ∀ n, ‖coeff q n‖ ≠ 0 := fun n => norm_ne_zero_iff.mpr (inv_ne_zero (hne n))
  have hf : ∀ n : ℕ, ((m * n).factorial : ℝ) ≠ 0 := fun n => by exact_mod_cast (m * n).factorial_ne_zero
  have h1q : (1 : 𝕜) - q ≠ 0 := fun h => by
    rw [← sub_eq_zero.mp h, norm_one] at hq
    exact lt_irrefl _ hq
  have hD : 0 < ‖1 - q‖ := norm_pos_iff.mpr h1q
  have hq0 : 0 < ‖q‖ := one_pos.trans hq
  set δ : ℝ := (1 - ‖q‖⁻¹) / ‖1 - q‖ with hδ
  have hδ0 : 0 < δ := div_pos (sub_pos.mpr (inv_lt_one_of_one_lt₀ hq)) hD
  have hbr : ∀ n, δ * ‖q‖ ^ (n + 1) ≤ ‖bracket q (n + 1)‖ := fun n => by
    have h1 : ‖q‖ ^ (n + 1) - 1 ≤ ‖1 - q‖ * ‖bracket q (n + 1)‖ := by
      rw [← norm_mul, one_sub_mul_bracket, ← norm_pow, ← norm_one (α := 𝕜), norm_sub_rev]
      exact norm_sub_norm_le _ _
    have h2 : (1 - ‖q‖⁻¹) * ‖q‖ ^ (n + 1) ≤ ‖q‖ ^ (n + 1) - 1 := by
      have h3 : ‖q‖⁻¹ * ‖q‖ ^ (n + 1) = ‖q‖ ^ n := by
        rw [pow_succ', inv_mul_cancel_left₀ hq0.ne']
      have h4 : 1 ≤ ‖q‖ ^ n := one_le_pow₀ hq.le
      rw [sub_mul, one_mul, h3]
      linarith
    rw [hδ, div_mul_eq_mul_div, div_le_iff₀ hD, mul_comm ‖bracket q (n + 1)‖]
    exact h2.trans h1
  refine summable_of_ratio_test_tendsto_lt_one zero_lt_one
    (Eventually.of_forall fun n => mul_ne_zero (hf n) (hc n)) ?_
  have hlim : Tendsto (fun n : ℕ => (m : ℝ) ^ m * δ⁻¹ * (((n + 1 : ℕ) : ℝ) ^ m / ‖q‖ ^ (n + 1))) atTop (𝓝 0) := by
    have := ((tendsto_pow_const_div_const_pow_of_one_lt m hq).comp (tendsto_add_atTop_nat 1)).const_mul
      ((m : ℝ) ^ m * δ⁻¹)
    rwa [mul_zero] at this
  refine squeeze_zero (fun n => by positivity) (fun n => ?_) hlim
  have hfac : ((m * (n + 1)).factorial : ℝ) ≤ (m * n).factorial * ((m : ℝ) * ((n + 1 : ℕ) : ℝ)) ^ m := by
    have h1 : (m * (n + 1)).factorial ≤ (m * n).factorial * (m * (n + 1)) ^ m := by
      rw [mul_add, mul_one, ← Nat.factorial_mul_ascFactorial]
      exact Nat.mul_le_mul_left _ (Nat.ascFactorial_le_pow_add _ _)
    exact_mod_cast h1
  have hbr0 : 0 < δ * ‖q‖ ^ (n + 1) := by positivity
  have h2 : ‖coeff q (n + 1)‖ = ‖coeff q n‖ * ‖bracket q (n + 1)‖⁻¹ := by
    rw [← coeff_ratio hne n, mul_div_cancel₀ _ (hc n)]
  have hf' : (0 : ℝ) < (m * n).factorial := by exact_mod_cast (m * n).factorial_pos
  have hc' : 0 < ‖coeff q n‖ := (norm_nonneg _).lt_of_ne' (hc n)
  rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity), h2,
    div_le_iff₀ (by positivity)]
  calc ((m * (n + 1)).factorial : ℝ) * (‖coeff q n‖ * ‖bracket q (n + 1)‖⁻¹)
      ≤ ((m * n).factorial * ((m : ℝ) * ((n + 1 : ℕ) : ℝ)) ^ m) * (‖coeff q n‖ * (δ * ‖q‖ ^ (n + 1))⁻¹) := by
        refine mul_le_mul hfac ?_ (by positivity) (by positivity)
        exact mul_le_mul_of_nonneg_left (inv_anti₀ hbr0 (hbr n)) hc'.le
    _ = _ := by
        rw [mul_pow, mul_inv, div_eq_mul_inv]
        ring

/-- **Order zero.** For `1 < ‖q‖` and every `ε > 0` the `q`-exponential is `O(exp ‖x‖^ε)`, and so is the
sum of the absolute values of its terms. -/
theorem order_zero {q : 𝕜} (hq : 1 < ‖q‖) {ε : ℝ} (hε : 0 < ε) :
    ∃ C, ∀ x : 𝕜, Summable (fun n => ‖coeff q n * x ^ n‖) ∧
      ∑' n, ‖coeff q n * x ^ n‖ ≤ C * Real.exp (‖x‖ ^ ε) := by
  obtain ⟨m, hm⟩ := exists_nat_gt ε⁻¹
  have hm0 : (0 : ℝ) < m := (inv_pos.mpr hε).trans hm
  have hmN : m ≠ 0 := by rintro rfl; simp at hm0
  have hs := summable_factorial_mul_coeff hq m
  refine ⟨∑' n, ((m * n).factorial : ℝ) * ‖coeff q n‖, fun x => ?_⟩
  have key : ∀ n, ‖coeff q n * x ^ n‖
      ≤ ((m * n).factorial : ℝ) * ‖coeff q n‖ * Real.exp (‖x‖ ^ ε) := by
    intro n
    have h1 : ‖x‖ ^ n ≤ (m * n).factorial * Real.exp (‖x‖ ^ ε) := by
      have hf1 : (1 : ℝ) ≤ (m * n).factorial := by exact_mod_cast (m * n).factorial_pos
      rcases le_total ‖x‖ 1 with hx | hx
      · calc ‖x‖ ^ n ≤ 1 := pow_le_one₀ (norm_nonneg _) hx
          _ ≤ 1 * 1 := by norm_num
          _ ≤ _ := mul_le_mul hf1 (Real.one_le_exp (by positivity)) zero_le_one (by positivity)
      · set y := ‖x‖ ^ ((m : ℝ)⁻¹) with hy
        have hy0 : 0 ≤ y := by positivity
        have h2 : ‖x‖ ^ n = y ^ (m * n) := by
          rw [pow_mul, hy, Real.rpow_inv_natCast_pow (norm_nonneg _) hmN]
        have h3 : y ≤ ‖x‖ ^ ε := Real.rpow_le_rpow_of_exponent_le hx (inv_le_of_inv_le₀ hε hm.le)
        have h4 := Real.pow_div_factorial_le_exp y hy0 (m * n)
        rw [div_le_iff₀ (by positivity), mul_comm (Real.exp y)] at h4
        rw [h2]
        exact h4.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr h3) (by positivity))
    rw [norm_mul, norm_pow, mul_comm ((m * n).factorial : ℝ), mul_assoc]
    exact mul_le_mul_of_nonneg_left h1 (norm_nonneg _)
  have hs' := hs.mul_right (Real.exp (‖x‖ ^ ε))
  have h5 := Summable.of_nonneg_of_le (fun n => norm_nonneg _) key hs'
  exact ⟨h5, (h5.tsum_le_tsum key hs').trans_eq (hs.tsum_mul_right _)⟩

end Asymptotic

end MathlibExt.QExponential
