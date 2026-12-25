import QOU.StandardModel.LeptonFramedGNSAndStrainOrder

/-!
# Framed GNS norm, full-twist trace and generic degree on the ruled τ word `σ₀⁶σ₁⁻¹`

Draft analogue of `LeptonFramedGNSAndStrainOrder` §2–§3 (stated there for the excluded word
`C0`). `τ = σ₀⁶σ₁⁻¹` has writhe `5`, so it enters the framed quantities with `wrNat = 5`.

**In words.**
1. *Generic degree.* `[3]_q!·τ_GenDeg(τ) = 0`, as for `μ` (`tauGenDegScaled_tau6`). (By exact
   computation the same vanishing holds for every `σ₀^{2k}σ₁⁻¹`, `k ≤ 5`; it is not claimed here.)
2. *Framed GNS norm.* `q²²(‖τ̃‖² − ‖μ̃‖²) = −(q² − 1)(q⁴ + 1)²` identically, so `‖τ̃‖ < ‖μ̃‖`
   for every `q > 1`; and `‖ẽ‖ < ‖τ̃‖` once `10q ≥ 11`. On `q ≥ 11/10` the order is
   `e < τ < μ`: the `C0` chain `e < μ < C0` does **not** carry over with τ in C0's place.
   (Exactly: `‖τ̃‖ < ‖ẽ‖` on `1 < q < 1.0508…`, so no single chain holds on all of `(1, 6/5]`.)
3. *Full-twist trace.* `q⁵(τ_D(Δ²τ) − τ_D(Δ²μ)) = (q² − 1)(q¹⁸ + q¹⁴ − q¹² + q¹⁰ − q⁸ + q⁶ − q⁴ + q² − 1)`,
   positive for `q > 1`; and `τ_D(Δ²τ) > τ_D(Δ²e)` once `10q ≥ 11`. With the source module's
   `μ < e` this gives `μ < e < τ` on `q ≥ 11/10`: τ is on top, where `C0` was at the bottom.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.T26.FramedGNSOrder

open QOU.StandardModel.LeptonFramedGNSAndStrainOrder Matrix

/-- The ruled τ word `σ₀⁶σ₁⁻¹` (letter `3 = σ₁⁻¹`). -/
def tau6Braid : Braid3Word := [0, 0, 0, 0, 0, 0, 3]

variable {R : Type*} [CommRing R]

theorem trace_strain21_tau6 (q : Rˣ) :
    (q : R) ^ 14 * (strain21 q tau6Braid).trace =
      ((q : R) ^ 4 + 1) * ((q : R) ^ 24 - (q : R) ^ 22 + (q : R) ^ 20 - (q : R) ^ 18 +
        (q : R) ^ 16 - (q : R) ^ 14 + (q : R) ^ 12 - (q : R) ^ 10 + (q : R) ^ 8 -
        (q : R) ^ 6 + (q : R) ^ 4 - (q : R) ^ 2 + 1) := by
  rw [show (q : R) ^ 14 * (strain21 q tau6Braid).trace =
        (q : R) ^ (2 * tau6Braid.length) * (strain21 q tau6Braid).trace from rfl,
      pow_two_len_trace_strain21]
  simp only [tau6Braid, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
    qRho21, Matrix.mul_one, qGen21, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
    Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

theorem trace_rho21_tau6 (q : Rˣ) :
    (q : R) ^ 7 * (rho21 q tau6Braid).trace =
      -(((q : R) ^ 2 - 1) * ((q : R) ^ 4 + 1) * ((q : R) ^ 8 + 1)) := by
  have hlen : tau6Braid.length = 7 := rfl
  rw [← hlen, pow_len_trace_rho21]
  simp only [tau6Braid, qRho21, Matrix.mul_one, qGen21, Matrix.trace, Matrix.diag_apply,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one]
  ring

theorem trace_strain21_mu (q : Rˣ) :
    (q : R) ^ 10 * (strain21 q muBraid).trace =
      ((q : R) ^ 4 + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) * ((q : R) ^ 12 - (q : R) ^ 6 + 1) := by
  rw [show (q : R) ^ 10 * (strain21 q muBraid).trace =
        (q : R) ^ (2 * muBraid.length) * (strain21 q muBraid).trace from rfl,
      pow_two_len_trace_strain21]
  simp only [muBraid, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
    qRho21, Matrix.mul_one, qGen21, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
    Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

theorem trace_rho21_mu (q : Rˣ) :
    (q : R) ^ 5 * (rho21 q muBraid).trace = -((q : R) ^ 10 - (q : R) ^ 8 +
      (q : R) ^ 6 - (q : R) ^ 4 + (q : R) ^ 2 - 1) := by
  have hlen : muBraid.length = 5 := rfl
  rw [← hlen, pow_len_trace_rho21]
  simp only [muBraid, qRho21, Matrix.mul_one, qGen21, Matrix.trace, Matrix.diag_apply,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one]
  ring

theorem trace_rho21_e (q : Rˣ) : (q : R) ^ 3 * (rho21 q eBraid).trace = 0 := by
  have hlen : eBraid.length = 3 := rfl
  rw [← hlen, pow_len_trace_rho21]
  simp only [eBraid, qRho21, Matrix.mul_one, qGen21, Matrix.trace, Matrix.diag_apply,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one]
  ring

/-- Cancel a power of the unit `q`. -/
theorem cancel_pow (q : Rˣ) (n : ℕ) {x y : R} (h : (q : R) ^ n * x = (q : R) ^ n * y) : x = y := by
  have hinv : (((q⁻¹ : Rˣ) : R)) ^ n * (q : R) ^ n = 1 := by
    rw [← mul_pow, Units.inv_mul, one_pow]
  calc x = ((((q⁻¹ : Rˣ) : R)) ^ n * (q : R) ^ n) * x := by rw [hinv, one_mul]
    _ = (((q⁻¹ : Rˣ) : R)) ^ n * ((q : R) ^ n * y) := by rw [mul_assoc, h]
    _ = y := by rw [← mul_assoc, hinv, one_mul]

/-- **Generic degree vanishes on τ**, as on μ. -/
theorem tauGenDegScaled_tau6 (q : Rˣ) : tauGenDegScaled q tau6Braid = 0 := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have h30 : ¬ ((3 : Braid3Letter) = 0 ∨ (3 : Braid3Letter) = 1) := by decide
  apply cancel_pow q 10
  have htr := trace_rho21_tau6 (R := R) q
  have hc1 : chi3Triv q tau6Braid = (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) := by
    simp only [tau6Braid, chi3Triv, true_or, h30, ite_true, ite_false, mul_one]; ring
  have hc3 : chi3Sign q tau6Braid = -((((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R)) := by
    simp only [tau6Braid, chi3Sign, true_or, h30, ite_true, ite_false, mul_one]; ring
  unfold tauGenDegScaled
  rw [hc1, hc3]
  set qi : R := ((q⁻¹ : Rˣ) : R) with hqi
  set t : R := (rho21 q tau6Braid).trace with ht
  have h1 : (q : R) ^ 19 * qi = (q : R) ^ 18 := by linear_combination (q : R) ^ 18 * hq
  have h2 : (q : R) ^ 3 * qi = (q : R) ^ 2 := by linear_combination (q : R) ^ 2 * hq
  have h3 : (q : R) ^ 11 * qi ^ 9 = (q : R) ^ 2 := by
    calc (q : R) ^ 11 * qi ^ 9 = (q : R) ^ 2 * ((q : R) * qi) ^ 9 := by ring
      _ = (q : R) ^ 2 := by rw [hq]; ring
  linear_combination ((q : R) ^ 4 + (q : R) ^ 3 * qi) * htr + h1 - h3 -
    (((q : R) ^ 2 - 1) * ((q : R) ^ 4 + 1) * ((q : R) ^ 8 + 1)) * h2

/-- **Exact framed-norm gap between τ and μ.** -/
theorem framed_tau6_sub_mu (q : Rˣ) :
    (q : R) ^ 22 * (framedGNSScaled q 5 tau6Braid - framedGNSScaled q 3 muBraid) =
      -(((q : R) ^ 2 - 1) * ((q : R) ^ 4 + 1) ^ 2) := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have h10 : (q : R) ^ 10 * (((q⁻¹ : Rˣ) : R)) ^ 10 = 1 := by rw [← mul_pow, hq, one_pow]
  have h6 : (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  have ht := trace_strain21_tau6 (R := R) q
  have hm := trace_strain21_mu (R := R) q
  unfold framedGNSScaled
  simp only [show 2 * 5 = 10 from rfl, show 2 * 3 = 6 from rfl]
  linear_combination ((q : R) ^ 10 * (((q⁻¹ : Rˣ) : R)) ^ 10) * ht -
    ((q : R) ^ 8 * (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6) * hm +
    (((q : R) ^ 4 + 1) * ((q : R) ^ 24 - (q : R) ^ 22 + (q : R) ^ 20 - (q : R) ^ 18 +
        (q : R) ^ 16 - (q : R) ^ 14 + (q : R) ^ 12 - (q : R) ^ 10 + (q : R) ^ 8 -
        (q : R) ^ 6 + (q : R) ^ 4 - (q : R) ^ 2 + 1)) * h10 -
    (q : R) ^ 8 * (((q : R) ^ 4 + 1) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) *
      ((q : R) ^ 12 - (q : R) ^ 6 + 1)) * h6

/-- **Exact framed-norm gap between τ and e.** -/
theorem framed_tau6_sub_e (q : Rˣ) :
    (q : R) ^ 22 * (framedGNSScaled q 5 tau6Braid - framedGNSScaled q 3 eBraid) =
      ((q : R) ^ 2 - 1) * ((q : R) ^ 26 + 2 * (q : R) ^ 22 + 2 * (q : R) ^ 18 -
        2 * (q : R) ^ 16 - 2 * (q : R) ^ 12 - 2 * (q : R) ^ 8 - 2 * (q : R) ^ 4 - 1) := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have h10 : (q : R) ^ 10 * (((q⁻¹ : Rˣ) : R)) ^ 10 = 1 := by rw [← mul_pow, hq, one_pow]
  have h6 : (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R)) ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  have ht := trace_strain21_tau6 (R := R) q
  unfold framedGNSScaled
  rw [(strain21_eBraid_eq_one_and_trace_two q).2.2]
  simp only [show 2 * 5 = 10 from rfl, show 2 * 3 = 6 from rfl]
  linear_combination ((q : R) ^ 10 * (((q⁻¹ : Rˣ) : R)) ^ 10) * ht +
    (((q : R) ^ 4 + 1) * ((q : R) ^ 24 - (q : R) ^ 22 + (q : R) ^ 20 - (q : R) ^ 18 +
        (q : R) ^ 16 - (q : R) ^ 14 + (q : R) ^ 12 - (q : R) ^ 10 + (q : R) ^ 8 -
        (q : R) ^ 6 + (q : R) ^ 4 - (q : R) ^ 2 + 1)) * h10 -
    2 * (q : R) ^ 18 * h6

/-- **Exact full-twist gaps.** -/
theorem fullTwist_tau6_sub (q : Rˣ) :
    (q : R) ^ 5 * (fullTwistTraceScaled q 5 tau6Braid - fullTwistTraceScaled q 3 muBraid) =
      ((q : R) ^ 2 - 1) * ((q : R) ^ 18 + (q : R) ^ 14 - (q : R) ^ 12 + (q : R) ^ 10 -
        (q : R) ^ 8 + (q : R) ^ 6 - (q : R) ^ 4 + (q : R) ^ 2 - 1) ∧
    (q : R) ^ 5 * (fullTwistTraceScaled q 5 tau6Braid - fullTwistTraceScaled q 3 eBraid) =
      ((q : R) ^ 2 - 1) * ((q : R) ^ 4 + 1) * ((q : R) ^ 14 - (q : R) ^ 8 - 1) := by
  have ht := trace_rho21_tau6 (R := R) q
  have hm := trace_rho21_mu (R := R) q
  have he := trace_rho21_e (R := R) q
  unfold fullTwistTraceScaled
  constructor
  · linear_combination ht - (q : R) ^ 2 * hm
  · linear_combination ht - (q : R) ^ 4 * he

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem lt_of_pow_mul_sub_neg (q : Kˣ) (n : ℕ) (hq : 0 < (q : K)) {a b : K}
    (h : (q : K) ^ n * (a - b) < 0) : a < b := by
  by_contra hle; push_neg at hle
  have : 0 ≤ (q : K) ^ n * (a - b) := mul_nonneg (pow_pos hq n).le (by linarith)
  linarith

/-- **Framed GNS order with τ: `e < τ < μ` for `q ≥ 11/10`** (and `τ < μ` for all `q > 1`). -/
theorem framedGNSScaled_e_lt_tau6_lt_mu (q : Kˣ) (hq11 : 11 ≤ 10 * (q : K)) :
    framedGNSScaled q 3 eBraid < framedGNSScaled q 5 tau6Braid ∧
      framedGNSScaled q 5 tau6Braid < framedGNSScaled q 3 muBraid := by
  set x : K := (q : K) with hx
  have hq1 : 1 < x := by linarith
  have hqpos : 0 < x := by linarith
  have hx2 : 0 < x ^ 2 - 1 := by nlinarith
  constructor
  · apply lt_of_pow_mul_sub_neg q 22 hqpos
    rw [show (q : K) ^ 22 * (framedGNSScaled q 3 eBraid - framedGNSScaled q 5 tau6Braid) =
        -((q : K) ^ 22 * (framedGNSScaled q 5 tau6Braid - framedGNSScaled q 3 eBraid)) by ring,
      framed_tau6_sub_e]
    have h18 : (11 : K) ^ 18 ≤ (10 * x) ^ 18 := pow_le_pow_left₀ (by norm_num) hq11 18
    have h18' : 5 < x ^ 18 := by
      have : (10 * x) ^ 18 = 10 ^ 18 * x ^ 18 := by ring
      nlinarith
    have hp4 : 1 ≤ x ^ 4 := one_le_pow₀ hq1.le
    have hp8 : x ^ 4 ≤ x ^ 8 := pow_le_pow_right₀ hq1.le (by norm_num)
    have hp12 : x ^ 12 ≤ x ^ 18 := pow_le_pow_right₀ hq1.le (by norm_num)
    have hp16 : x ^ 16 ≤ x ^ 22 := pow_le_pow_right₀ hq1.le (by norm_num)
    have h8pos : 0 < x ^ 8 := pow_pos hqpos 8
    have h26 : 5 * x ^ 8 < x ^ 26 := by
      rw [show x ^ 26 = x ^ 8 * x ^ 18 by ring]; nlinarith
    have hpe : 0 < x ^ 26 + 2 * x ^ 22 + 2 * x ^ 18 - 2 * x ^ 16 - 2 * x ^ 12 -
        2 * x ^ 8 - 2 * x ^ 4 - 1 := by linarith
    have := mul_pos hx2 hpe
    linarith
  · apply lt_of_pow_mul_sub_neg q 22 hqpos
    rw [framed_tau6_sub_mu]
    have : 0 < (x ^ 2 - 1) * (x ^ 4 + 1) ^ 2 := by positivity
    linarith

/-- **Full-twist order with τ: `τ` above `μ` for `q > 1`, above `e` for `q ≥ 11/10`.** -/
theorem fullTwistTraceScaled_mu_e_lt_tau6 (q : Kˣ) (hq11 : 11 ≤ 10 * (q : K)) :
    fullTwistTraceScaled q 3 muBraid < fullTwistTraceScaled q 5 tau6Braid ∧
      fullTwistTraceScaled q 3 eBraid < fullTwistTraceScaled q 5 tau6Braid := by
  set x : K := (q : K) with hx
  have hq1 : 1 < x := by linarith
  have hqpos : 0 < x := by linarith
  have hx2 : 0 < x ^ 2 - 1 := by nlinarith
  obtain ⟨hdm, hde⟩ := fullTwist_tau6_sub (R := K) q
  constructor
  · apply lt_of_pow_mul_sub_neg q 5 hqpos
    rw [show (q : K) ^ 5 * (fullTwistTraceScaled q 3 muBraid - fullTwistTraceScaled q 5 tau6Braid) =
        -((q : K) ^ 5 * (fullTwistTraceScaled q 5 tau6Braid - fullTwistTraceScaled q 3 muBraid))
        by ring, hdm]
    have a1 : x ^ 12 ≤ x ^ 14 := pow_le_pow_right₀ hq1.le (by norm_num)
    have a2 : x ^ 8 ≤ x ^ 10 := pow_le_pow_right₀ hq1.le (by norm_num)
    have a3 : x ^ 4 ≤ x ^ 6 := pow_le_pow_right₀ hq1.le (by norm_num)
    have a4 : 1 ≤ x ^ 2 := one_le_pow₀ hq1.le
    have a5 : 0 < x ^ 18 := pow_pos hqpos 18
    have hp : 0 < x ^ 18 + x ^ 14 - x ^ 12 + x ^ 10 - x ^ 8 + x ^ 6 - x ^ 4 + x ^ 2 - 1 := by
      linarith
    have := mul_pos hx2 hp
    linarith
  · apply lt_of_pow_mul_sub_neg q 5 hqpos
    rw [show (q : K) ^ 5 * (fullTwistTraceScaled q 3 eBraid - fullTwistTraceScaled q 5 tau6Braid) =
        -((q : K) ^ 5 * (fullTwistTraceScaled q 5 tau6Braid - fullTwistTraceScaled q 3 eBraid))
        by ring, hde]
    have h6 : (11 : K) ^ 6 ≤ (10 * x) ^ 6 := pow_le_pow_left₀ (by norm_num) hq11 6
    have h8 : (11 : K) ^ 8 ≤ (10 * x) ^ 8 := pow_le_pow_left₀ (by norm_num) hq11 8
    have b6 : 771561 ≤ 10 ^ 6 * (x ^ 6 - 1) := by
      have : (10 * x) ^ 6 = 10 ^ 6 * x ^ 6 := by ring
      nlinarith
    have b8 : 214358881 ≤ 10 ^ 8 * x ^ 8 := by
      have : (10 * x) ^ 8 = 10 ^ 8 * x ^ 8 := by ring
      nlinarith
    have hprod : (214358881 : K) * 771561 ≤ (10 ^ 8 * x ^ 8) * (10 ^ 6 * (x ^ 6 - 1)) :=
      mul_le_mul b8 b6 (by norm_num) (by linarith)
    have hp : 0 < x ^ 14 - x ^ 8 - 1 := by nlinarith
    have : 0 < (x ^ 2 - 1) * (x ^ 4 + 1) * (x ^ 14 - x ^ 8 - 1) := by positivity
    linarith

end Ordered

end QOU.StandardModel.T26.FramedGNSOrder
