import MathlibExt.HasseNewtonZeta
import QOU.Transcendental.Zeta.HasseNegativeIntegers
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.NormedSpace.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Convergence of the Hasse–Sondow series, and its value

Archimedean step: T2 QOU.Transcendental.Zeta.HasseConvergence.hasseConvergesEverywhere

The Hasse–Sondow series is `Σ_{n ≥ 0} 2^{−n−1} Δ_n(s)`, where
`Δ_n(s) = Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s}` is the `n`-th forward difference of
`k ↦ (k+1)^{−s}` (Hasse, Math. Z. 32 (1930) 458–464; Sondow, Proc. AMS 120 (1994) 421–424).

**The idea.** The Newton kernel `e^{−t}(1 − e^{−t})^n` lies in `[0, e^{−t}]` for `t ≥ 0`. Its
Mellin transform is `Γ(s) Δ_n(s)` (`mellin_kernel`). So `‖Γ(s) Δ_n(s)‖ ≤ Γ(Re s)`, uniformly
in `n`, and the series is dominated by a geometric series. This is the analytic shadow of the
algebraic fact in `MathlibExt.HasseNewtonZeta`: `e^t(1 − e^t)^n ∈ (t^n)`.

**Results** (sorry-free, no new axioms):
* `norm_delta_le`: `‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖` for `Re s > 0`, for every `n`.
* `summable_hasse`: the series converges absolutely for `Re s > 0`.
* `norm_tsum_hasse_le`: its sum has norm at most `Γ(Re s)/‖Γ(s)‖`.
* `hasSum_hasse_neg_nat`: at `s = −m` the series is a finite sum, with value
  `(1 − 2^{1+m}) ζ(−m)`.
* `hasSum_hasse_zeta`: for `Re s > 1` the series sums to `(1 − 2^{1−s}) ζ(s)`. Proof: sum the
  kernels under the Mellin integral to get `e^{−t}/(1 + e^{−t})`, whose Mellin transform is
  `Γ(s) Σ_k (−1)^k (k+1)^{−s}` (Dirichlet `η`), and `η = (1 − 2^{1−s}) ζ`.
* `delta_succ_sub_one`: the shift recurrence `Δ_n(s − 1) = (n+1) Δ_n(s) − n Δ_{n−1}(s)`,
  from `(k+1) C(n,k) = (n+1) C(n,k) − n C(n−1,k)`.
* `norm_delta_sub_nat_le`: `‖Δ_n(t − i)‖ ≤ 2^i Γ(Re t)/‖Γ(t)‖ (n+1)^i` for `Re t > 0`, so
  `Δ_n(s)` grows at most polynomially in `n` for every `s`.
* `hasseConvergesEverywhere`: the series converges absolutely for every `s ∈ ℂ`.
* `differentiable_hasse`: its sum is entire (locally uniform bounds on compact balls).
* `hasseZetaIdentity`: it equals `(1 − 2^{1−s}) ζ(s)` for every `s ≠ 1`, by the identity
  principle on the connected set `ℂ \ {1}`.

The step from `Re s > 0` to all of `ℂ` uses only the binomial recurrence, not a Nörlund–Rice
contour estimate. The analytic input is the Mellin bound at `Re s > 0` and the uniqueness of
holomorphic continuation.
-/

namespace QOU.Transcendental.Zeta.HasseConvergence

open Finset MeasureTheory Set Filter

/-- The `n`-th forward difference of `k ↦ (k+1)^{−s}` at `0`. -/
noncomputable def delta (n : ℕ) (s : ℂ) : ℂ :=
  ∑ k ∈ range (n + 1), (-1 : ℂ) ^ k * (n.choose k : ℂ) * ((k : ℂ) + 1) ^ (-s)

/-- The Newton kernel `e^{−t}(1 − e^{−t})^n`. -/
noncomputable def kernel (n : ℕ) (t : ℝ) : ℝ := Real.exp (-t) * (1 - Real.exp (-t)) ^ n

/-- Binomial expansion of the kernel into exponentials. -/
theorem kernel_expand (n : ℕ) (t : ℝ) :
    ∑ k ∈ range (n + 1), (-1 : ℝ) ^ k * (n.choose k : ℝ) * Real.exp (-((k : ℝ) + 1) * t) =
      kernel n t := by
  rw [kernel, show 1 - Real.exp (-t) = -Real.exp (-t) + 1 by ring, add_pow, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [show -((k : ℝ) + 1) * t = -t + k * (-t) by ring, Real.exp_add, Real.exp_nat_mul,
    neg_pow, one_pow]
  ring

theorem kernel_nonneg (n : ℕ) {t : ℝ} (ht : 0 ≤ t) : 0 ≤ kernel n t := by
  have : Real.exp (-t) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  exact mul_nonneg (Real.exp_pos _).le (pow_nonneg (by linarith) _)

theorem kernel_le (n : ℕ) {t : ℝ} (ht : 0 ≤ t) : kernel n t ≤ Real.exp (-t) := by
  have h1 : Real.exp (-t) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  have h0 := Real.exp_pos (-t)
  exact mul_le_of_le_one_right h0.le (pow_le_one₀ (by linarith) (by linarith))

/-- **Mellin transform of the Newton kernel**: `∫₀^∞ t^{s−1} e^{−t}(1−e^{−t})^n dt = Γ(s) Δ_n(s)`
for `Re s > 0`. -/
theorem mellin_kernel (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    mellin (fun t => (kernel n t : ℂ)) s = Complex.Gamma s * delta n s := by
  have hp : ∀ k : ℕ, ((-1 : ℂ) ^ k * (n.choose k : ℂ)) = 0 ∨ 0 < ((k : ℝ) + 1) :=
    fun k => Or.inr (by positivity)
  have hz : ∀ k ∉ range (n + 1), ((-1 : ℂ) ^ k * (n.choose k : ℂ)) = 0 := fun k hk => by
    rw [Finset.mem_range, not_lt] at hk
    rw [Nat.choose_eq_zero_of_lt (by omega)]; simp
  have hF : ∀ t ∈ Ioi (0 : ℝ), HasSum (fun k : ℕ => ((-1 : ℂ) ^ k * (n.choose k : ℂ)) *
      (Real.exp (-((k : ℝ) + 1) * t) : ℂ)) (kernel n t : ℂ) := by
    intro t _
    have := hasSum_sum_of_ne_finset_zero (s := range (n + 1))
      (f := fun k : ℕ => ((-1 : ℂ) ^ k * (n.choose k : ℂ)) *
        (Real.exp (-((k : ℝ) + 1) * t) : ℂ)) (fun k hk => by simp only [hz k hk, zero_mul])
      (L := SummationFilter.unconditional ℕ)
    convert this using 1
    rw [← kernel_expand]; push_cast; rfl
  have hsum : Summable fun k : ℕ => ‖(-1 : ℂ) ^ k * (n.choose k : ℂ)‖ / ((k : ℝ) + 1) ^ s.re :=
    summable_of_ne_finset_zero (s := range (n + 1)) fun k hk => by simp [hz k hk]
  have H := hasSum_mellin hp hs hF hsum
  rw [← H.tsum_eq, tsum_eq_sum (s := range (n + 1)), delta, Finset.mul_sum]
  · refine Finset.sum_congr rfl fun k _ => ?_
    push_cast
    rw [Complex.cpow_neg, div_eq_mul_inv]; ring
  · intro k hk; simp [hz k hk]

/-- **Uniform bound**: `‖Γ(s) Δ_n(s)‖ ≤ Γ(Re s)` for every `n`, when `Re s > 0`. -/
theorem norm_Gamma_mul_delta_le (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    ‖Complex.Gamma s * delta n s‖ ≤ Real.Gamma s.re := by
  rw [← mellin_kernel n hs, mellin, Real.Gamma_eq_integral hs]
  refine norm_integral_le_of_norm_le (Real.GammaIntegral_convergent hs) ?_
  refine (ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall fun t ht => ?_)
  rw [smul_eq_mul, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos ht, Complex.sub_re,
    Complex.one_re, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (kernel_nonneg n
      (le_of_lt ht)), mul_comm]
  exact mul_le_mul_of_nonneg_right (kernel_le n (le_of_lt ht)) (Real.rpow_nonneg ht.le _)

/-- **Explicit bound on the forward differences**: `‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖`, uniformly
in `n`, for `Re s > 0`. -/
theorem norm_delta_le (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    ‖delta n s‖ ≤ Real.Gamma s.re / ‖Complex.Gamma s‖ := by
  have hG : 0 < ‖Complex.Gamma s‖ := norm_pos_iff.2 (Complex.Gamma_ne_zero_of_re_pos hs)
  rw [le_div_iff₀ hG, mul_comm, ← norm_mul]
  exact norm_Gamma_mul_delta_le n hs

/-- **The Hasse–Sondow series converges absolutely for `Re s > 0`.** -/
theorem summable_hasse {s : ℂ} (hs : 0 < s.re) :
    Summable fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s := by
  refine Summable.of_norm_bounded
    (g := fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * (Real.Gamma s.re / ‖Complex.Gamma s‖)) ?_ ?_
  · exact ((summable_geometric_two.mul_left (1 / 2)).mul_right
      (Real.Gamma s.re / ‖Complex.Gamma s‖)).congr fun n => by ring
  · intro n
    rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    exact mul_le_mul_of_nonneg_left (norm_delta_le n hs) (by positivity)

/-- **Explicit bound on the sum**: `‖Σ_n 2^{−n−1} Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖` for `Re s > 0`. -/
theorem norm_tsum_hasse_le {s : ℂ} (hs : 0 < s.re) :
    ‖∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s‖ ≤ Real.Gamma s.re / ‖Complex.Gamma s‖ := by
  refine tsum_of_norm_bounded (g := fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) *
    (Real.Gamma s.re / ‖Complex.Gamma s‖)) ?_ ?_
  · have := (hasSum_geometric_two.mul_left (1 / 2)).mul_right (Real.Gamma s.re / ‖Complex.Gamma s‖)
    convert this using 1
    · funext n; ring
    · ring
  · intro n
    rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    exact mul_le_mul_of_nonneg_left (norm_delta_le n hs) (by positivity)


/-! ## The negative integers: the series is a finite sum -/

open HasseNewton in
/-- At `s = −m` the forward difference is the rational `d(n, m)` of `MathlibExt.HasseNewtonZeta`. -/
theorem delta_neg_nat (n m : ℕ) : delta n (-(m : ℂ)) = (d n m : ℂ) := by
  rw [delta, d]; push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [neg_neg, Complex.cpow_natCast]

open HasseNewton in
/-- **At `s = −m` the Hasse series converges to `(1 − 2^{1+m}) ζ(−m)`**: its terms vanish for
`n > m` (the Newton filtration), and the finite sum is `H(m)`. -/
theorem hasSum_hasse_neg_nat (m : ℕ) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (-(m : ℂ)))
      ((1 - 2 ^ (m + 1)) * riemannZeta (-(m : ℂ))) := by
  rw [HasseNegativeIntegers.one_sub_two_pow_mul_riemannZeta_neg_nat, H]
  have := hasSum_sum_of_ne_finset_zero (s := range (m + 1)) (L := SummationFilter.unconditional ℕ)
    (f := fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n (-(m : ℂ))) (fun n hn => by
      rw [Finset.mem_range, not_lt] at hn
      simp only [delta_neg_nat, d_eq_zero_of_lt (show m < n by omega), Rat.cast_zero, mul_zero])
  convert this using 1
  push_cast
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [delta_neg_nat]

/-! ## The identity with `ζ` for `Re s > 1` -/

/-- The generating kernel `Σ_n 2^{−n−1} e^{−t}(1−e^{−t})^n = e^{−t}/(1+e^{−t})`. -/
noncomputable def etaKernel (t : ℝ) : ℝ := Real.exp (-t) / (1 + Real.exp (-t))

theorem hasSum_kernel {t : ℝ} (ht : 0 < t) :
    HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * kernel n t) (etaKernel t) := by
  have h0 := Real.exp_pos (-t)
  have h1 : Real.exp (-t) < 1 := Real.exp_lt_one_iff.2 (by linarith)
  have hg := (hasSum_geometric_of_lt_one (r := (1 - Real.exp (-t)) / 2) (by linarith)
    (by linarith)).mul_left (Real.exp (-t) / 2)
  have h2 : 1 + Real.exp (-t) ≠ 0 := by positivity
  convert hg using 1
  · funext n; simp only [kernel, div_pow, one_div, inv_pow, pow_succ]; ring
  · rw [etaKernel, show 1 - (1 - Real.exp (-t)) / 2 = (1 + Real.exp (-t)) / 2 by ring]
    field_simp

/-- `e^{−t}/(1+e^{−t}) = Σ_k (−1)^k e^{−(k+1)t}` for `t > 0`. -/
theorem hasSum_etaKernel {t : ℝ} (ht : 0 < t) :
    HasSum (fun k : ℕ => (-1 : ℂ) ^ k * (Real.exp (-((k : ℝ) + 1) * t) : ℂ))
      (etaKernel t : ℂ) := by
  have h0 := Real.exp_pos (-t)
  have h1 : Real.exp (-t) < 1 := Real.exp_lt_one_iff.2 (by linarith)
  have hg := (hasSum_geometric_of_abs_lt_one (r := -Real.exp (-t))
    (by rw [abs_neg, abs_of_pos h0]; exact h1)).mul_right (Real.exp (-t))
  have hc := Complex.hasSum_ofReal.2 hg
  convert hc using 1
  · funext k
    rw [show -((k : ℝ) + 1) * t = -t + k * (-t) by ring, Real.exp_add, Real.exp_nat_mul, neg_pow]
    push_cast; ring
  · rw [etaKernel, sub_neg_eq_add, add_comm, div_eq_mul_inv, mul_comm]

/-- Mellin transform of the generating kernel, as the alternating Dirichlet series
`Γ(s) Σ_k (−1)^k (k+1)^{−s}`, for `Re s > 1`. -/
theorem hasSum_mellin_etaKernel {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun k : ℕ => Complex.Gamma s * (-1 : ℂ) ^ k / (((k : ℝ) + 1 : ℝ) : ℂ) ^ s)
      (mellin (fun t => (etaKernel t : ℂ)) s) := by
  refine hasSum_mellin (fun k => Or.inr (by positivity)) (by linarith)
    (fun t ht => hasSum_etaKernel ht) ?_
  refine ((Real.summable_one_div_nat_add_rpow 1 s.re).2 hs).congr fun k => ?_
  rw [norm_pow, norm_neg, norm_one, one_pow, abs_of_pos (by positivity)]

/-- The Newton kernels, weighted by `2^{−n−1}`, sum under the Mellin integral:
`Σ_n 2^{−n−1} Γ(s) Δ_n(s) = ∫₀^∞ t^{s−1} e^{−t}/(1+e^{−t}) dt` for `Re s > 0`. -/
theorem hasSum_mellin_kernels {s : ℂ} (hs : 0 < s.re) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * (Complex.Gamma s * delta n s))
      (mellin (fun t => (etaKernel t : ℂ)) s) := by
  set F : ℕ → ℝ → ℂ := fun n t => (t : ℂ) ^ (s - 1) * (((1 / 2 : ℝ) ^ (n + 1) * kernel n t : ℝ) : ℂ)
    with hFdef
  set g : ℕ → ℝ → ℝ := fun n t => (1 / 2 : ℝ) ^ (n + 1) * (Real.exp (-t) * t ^ (s.re - 1))
    with hgdef
  have hgi : ∀ n, Integrable (g n) (volume.restrict (Ioi 0)) := fun n =>
    (Real.GammaIntegral_convergent hs).const_mul _
  have hcp : ContinuousOn (fun t : ℝ => (t : ℂ) ^ (s - 1)) (Ioi 0) := fun x hx =>
    ((continuousAt_cpow_const (Complex.ofReal_mem_slitPlane.2 hx)).comp
      Complex.continuous_ofReal.continuousAt).continuousWithinAt
  have hkc : ∀ n, Continuous fun t : ℝ => (((1 / 2 : ℝ) ^ (n + 1) * kernel n t : ℝ) : ℂ) :=
    fun n => Complex.continuous_ofReal.comp (by unfold kernel; fun_prop)
  have hbound : ∀ n, ∀ t ∈ Ioi (0 : ℝ), ‖F n t‖ ≤ g n t := fun n t ht => by
    simp only [hFdef, hgdef]
    rw [norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos ht, Complex.sub_re, Complex.one_re,
      Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (mul_nonneg (by positivity) (kernel_nonneg n (le_of_lt ht)))]
    have := kernel_le n (le_of_lt (show (0 : ℝ) < t from ht))
    have hp := Real.rpow_nonneg (le_of_lt (show (0 : ℝ) < t from ht)) (s.re - 1)
    nlinarith [mul_le_mul_of_nonneg_left this hp, pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) (n + 1)]
  have hFi : ∀ n, Integrable (F n) (volume.restrict (Ioi 0)) := fun n =>
    (hgi n).mono' ((hcp.mul (hkc n).continuousOn).aestronglyMeasurable measurableSet_Ioi)
      ((ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall (hbound n)))
  have hsum : Summable fun n => ∫ t in Ioi (0 : ℝ), ‖F n t‖ := by
    refine Summable.of_nonneg_of_le (fun n => integral_nonneg fun _ => norm_nonneg _)
      (fun n => integral_mono_of_nonneg (Eventually.of_forall fun _ => norm_nonneg _) (hgi n)
        ((ae_restrict_iff' measurableSet_Ioi).mpr (Eventually.of_forall (hbound n))))
      ?_
    simp only [hgdef, integral_const_mul]
    exact (summable_geometric_two.mul_left (1 / 2)).mul_right _ |>.congr fun n => by ring
  have H := hasSum_integral_of_summable_integral_norm hFi hsum
  convert H using 1
  · funext n
    rw [← mellin_kernel n hs, mellin, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun t _ => ?_
    simp only [hFdef, smul_eq_mul]; push_cast; ring
  · rw [mellin]
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    simp only [hFdef, smul_eq_mul]
    rw [tsum_mul_left, ← Complex.ofReal_tsum, (hasSum_kernel ht).tsum_eq]

/-- `Σ_k (−1)^k (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)` for `Re s > 1`. -/
theorem hasSum_alternating_zeta {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun k : ℕ => (-1 : ℂ) ^ k / ((k : ℂ) + 1) ^ s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  let a : ℕ → ℂ := fun k => 1 / ((k : ℂ) + 1) ^ s
  have hsa : Summable a := by
    have := (summable_nat_add_iff 1).2 (Complex.summable_one_div_nat_cpow.2 hs)
    refine this.congr fun k => ?_
    simp only [a, Nat.cast_add, Nat.cast_one]
  have hA : HasSum a (riemannZeta s) := by
    rw [zeta_eq_tsum_one_div_nat_add_one_cpow hs]; exact hsa.hasSum
  have hodd : ∀ j : ℕ, a (2 * j + 1) = 2 ^ (-s) * a j := fun j => by
    simp only [a]
    rw [show ((2 * j + 1 : ℕ) : ℂ) + 1 = ((2 : ℝ) : ℂ) * (((j : ℝ) + 1 : ℝ) : ℂ) by push_cast; ring,
      Complex.mul_cpow_ofReal_nonneg (by norm_num) (by positivity), Complex.cpow_neg]
    push_cast
    rw [one_div, one_div, mul_inv]
  let b : ℕ → ℂ := fun k => if Odd k then a k else 0
  have hb : HasSum b (2 ^ (-s) * riemannZeta s) := by
    have he : HasSum (fun j : ℕ => b (2 * j)) 0 := by
      convert (hasSum_zero : HasSum (fun _ : ℕ => (0 : ℂ)) 0) using 1
      funext j; simp only [b, if_neg (Nat.not_odd_iff_even.2 (even_two_mul j))]
    have ho : HasSum (fun j : ℕ => b (2 * j + 1)) (2 ^ (-s) * riemannZeta s) := by
      convert hA.mul_left (2 ^ (-s)) using 1
      funext j; simp only [b, if_pos (odd_two_mul_add_one j), hodd]
    have := he.even_add_odd ho
    rwa [zero_add] at this
  have hab := hA.sub (hb.mul_left 2)
  convert hab using 1
  · funext k
    rcases Nat.even_or_odd k with h | h
    · simp only [b, a, h.neg_one_pow, if_neg (Nat.not_odd_iff_even.2 h)]; ring
    · simp only [b, a, h.neg_one_pow, if_pos h]; ring
  · rw [Complex.cpow_sub _ _ two_ne_zero, Complex.cpow_one, Complex.cpow_neg]; ring

/-- **Hasse–Sondow identity for `Re s > 1`** (Hasse 1930; Sondow 1994):
`Σ_n 2^{−n−1} Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)`. -/
theorem hasSum_hasse_zeta {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  have hG : Complex.Gamma s ≠ 0 := Complex.Gamma_ne_zero_of_re_pos (by linarith)
  have h1 := hasSum_mellin_kernels (s := s) (by linarith)
  have h2 := hasSum_mellin_etaKernel hs
  have h3 := (hasSum_alternating_zeta hs).mul_left (Complex.Gamma s)
  have h2' : HasSum (fun k : ℕ => Complex.Gamma s * ((-1 : ℂ) ^ k / ((k : ℂ) + 1) ^ s))
      (mellin (fun t => (etaKernel t : ℂ)) s) := by
    convert h2 using 1; funext k; push_cast; ring
  have e : mellin (fun t => (etaKernel t : ℂ)) s = Complex.Gamma s * ((1 - 2 ^ (1 - s)) *
      riemannZeta s) := h2'.unique h3
  rw [e] at h1
  have := h1.mul_left (Complex.Gamma s)⁻¹
  convert this using 1
  · funext n; field_simp
  · field_simp

/-! ## The full statements (both proved below) -/

/-- **Hasse (1930), Sondow (1994)**: the Hasse series converges for every complex `s`.
Proved below as `hasseConvergesEverywhere`. -/
def HasseConvergesEverywhere : Prop :=
  ∀ s : ℂ, Summable fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s

/-- **Hasse (1930), Sondow (1994)**: the Hasse series sums to `(1 − 2^{1−s}) ζ(s)` for all
`s ≠ 1`. Proved below as `hasseZetaIdentity`. -/
def HasseZetaIdentity : Prop :=
  ∀ s : ℂ, s ≠ 1 → HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
    ((1 - 2 ^ (1 - s)) * riemannZeta s)


/-! ## Convergence for every `s`: a three-term recurrence in `s ↦ s − 1`

Multiplying `(k+1)^{−s}` by `k+1` shifts `s` to `s − 1`. On binomial coefficients,
`(k+1) C(n,k) = (n+1) C(n,k) − n C(n−1,k)`, so
`Δ_n(s − 1) = (n+1) Δ_n(s) − n Δ_{n−1}(s)` (`delta_succ_sub_one`). Starting from the uniform
bound for `Re s > 0`, each step down costs one factor of `n + 1`:
`‖Δ_n(s − i)‖ ≤ 2^i Γ(Re s)/‖Γ(s)‖ · (n+1)^i` (`norm_delta_sub_nat_le`). Polynomial growth
against `2^{−n}` gives convergence everywhere. No contour integral is needed. -/

theorem delta_zero (s : ℂ) : delta 0 s = 1 := by simp [delta]

/-- **The shift recurrence**: `Δ_{m+1}(s − 1) = (m+2) Δ_{m+1}(s) − (m+1) Δ_m(s)`. -/
theorem delta_succ_sub_one (m : ℕ) (s : ℂ) :
    delta (m + 1) (s - 1) = (m + 2 : ℂ) * delta (m + 1) s - (m + 1 : ℂ) * delta m s := by
  have hB : (m + 1 : ℂ) * delta m s = ∑ k ∈ range (m + 1 + 1),
      (m + 1 : ℂ) * ((-1 : ℂ) ^ k * (m.choose k : ℂ) * ((k : ℂ) + 1) ^ (-s)) := by
    rw [Finset.sum_range_succ, Nat.choose_succ_self, delta, Finset.mul_sum]; simp
  rw [hB, delta, delta, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ m + 1 := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
  have hc : (m.choose k : ℂ) * (m + 1) = ((m + 1).choose k : ℂ) * ((m + 1 : ℂ) - k) := by
    have := congrArg (fun x : ℕ => (x : ℂ)) (Nat.choose_mul_succ_eq m k)
    push_cast [Nat.cast_sub hk'] at this; exact this
  have hx : ((k : ℂ) + 1) ≠ 0 := by norm_cast
  have hp : ((k : ℂ) + 1) ^ (-(s - 1)) = ((k : ℂ) + 1) * ((k : ℂ) + 1) ^ (-s) := by
    rw [show -(s - 1) = 1 + -s by ring, Complex.cpow_add _ _ hx, Complex.cpow_one]
  rw [hp]
  linear_combination ((-1 : ℂ) ^ k * ((k : ℂ) + 1) ^ (-s)) * hc

/-- One step down in `s` costs one factor of `n + 1`. -/
theorem norm_delta_sub_one_le {t : ℂ} {C : ℝ} {i : ℕ}
    (h : ∀ m : ℕ, ‖delta m t‖ ≤ C * ((m : ℝ) + 1) ^ i) (n : ℕ) :
    ‖delta n (t - 1)‖ ≤ 2 * C * ((n : ℝ) + 1) ^ (i + 1) := by
  have hC : 1 ≤ C := by simpa [delta_zero] using h 0
  rcases n with _ | m
  · simp [delta_zero]; linarith
  · rw [delta_succ_sub_one]
    have h1 := h (m + 1)
    have h2 := h m
    push_cast at h1 ⊢
    have hm : ((m : ℝ) + 1) ^ i ≤ ((m : ℝ) + 1 + 1) ^ i :=
      pow_le_pow_left₀ (by positivity) (by linarith) i
    calc ‖(m + 2 : ℂ) * delta (m + 1) t - (m + 1 : ℂ) * delta m t‖
        ≤ ‖(m + 2 : ℂ)‖ * ‖delta (m + 1) t‖ + ‖(m + 1 : ℂ)‖ * ‖delta m t‖ := by
          rw [← norm_mul, ← norm_mul]; exact norm_sub_le _ _
      _ ≤ ((m : ℝ) + 2) * (C * ((m : ℝ) + 1 + 1) ^ i) + ((m : ℝ) + 1) * (C * ((m : ℝ) + 1) ^ i) := by
          have e1 : ‖(m + 2 : ℂ)‖ = (m : ℝ) + 2 := by
            rw [show (m + 2 : ℂ) = ((m + 2 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
            push_cast; ring
          have e2 : ‖(m + 1 : ℂ)‖ = (m : ℝ) + 1 := by
            rw [show (m + 1 : ℂ) = ((m + 1 : ℕ) : ℂ) by push_cast; ring, Complex.norm_natCast]
            push_cast; ring
          rw [e1, e2]
          gcongr
      _ ≤ 2 * C * ((m : ℝ) + 1 + 1) ^ (i + 1) := by
          rw [pow_succ]
          have hC0 : 0 ≤ C := by linarith
          nlinarith [mul_le_mul_of_nonneg_left hm (show 0 ≤ C * ((m : ℝ) + 1) by positivity),
            pow_nonneg (show (0 : ℝ) ≤ (m : ℝ) + 1 + 1 by positivity) i]

/-- The constant `Γ(Re t)/‖Γ(t)‖` of the uniform bound. -/
noncomputable def gammaRatio (t : ℂ) : ℝ := Real.Gamma t.re / ‖Complex.Gamma t‖

/-- **Polynomial growth of the forward differences**: for `Re t > 0` and every `i`,
`‖Δ_n(t − i)‖ ≤ 2^i Γ(Re t)/‖Γ(t)‖ · (n+1)^i`. -/
theorem norm_delta_sub_nat_le {t : ℂ} (ht : 0 < t.re) (i : ℕ) (n : ℕ) :
    ‖delta n (t - i)‖ ≤ 2 ^ i * gammaRatio t * ((n : ℝ) + 1) ^ i := by
  induction i generalizing n with
  | zero => simpa [gammaRatio] using norm_delta_le n ht
  | succ i ih =>
    have := norm_delta_sub_one_le (t := t - i) (C := 2 ^ i * gammaRatio t) ih n
    rw [show t - ((i + 1 : ℕ) : ℂ) = t - i - 1 by push_cast; ring, pow_succ]
    linarith

/-- The majorant `2^{−n−1} A (n+1)^i` is summable. -/
theorem summable_majorant (A : ℝ) (i : ℕ) :
    Summable fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * (A * ((n : ℝ) + 1) ^ i) := by
  have h := (summable_nat_add_iff 1).2
    (summable_pow_mul_geometric_of_norm_lt_one (R := ℝ) i (r := 1 / 2) (by norm_num))
  refine (h.mul_left A).congr fun n => ?_
  push_cast; ring

/-- **The Hasse–Sondow series converges absolutely for every complex `s`.** -/
theorem summable_norm_hasse (s : ℂ) :
    Summable fun n : ℕ => ‖(1 / 2 : ℂ) ^ (n + 1) * delta n s‖ := by
  obtain ⟨i, hi⟩ := exists_nat_gt (-s.re)
  have ht : 0 < (s + i).re := by simp; linarith
  refine (summable_majorant (2 ^ i * gammaRatio (s + i)) i).of_nonneg_of_le
    (fun _ => norm_nonneg _) fun n => ?_
  rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  have := norm_delta_sub_nat_le ht i n
  rw [add_sub_cancel_right] at this
  exact mul_le_mul_of_nonneg_left this (by positivity)

theorem hasseConvergesEverywhere : HasseConvergesEverywhere := fun s =>
  (summable_norm_hasse s).of_norm

/-! ## The identity for all `s ≠ 1`, by analytic continuation -/

theorem differentiable_delta (n : ℕ) : Differentiable ℂ (delta n) := by
  unfold delta
  refine Differentiable.fun_sum fun k _ => (differentiable_const _).mul
    (differentiable_id.neg.const_cpow (Or.inl ?_))
  norm_cast

theorem continuousOn_gammaRatio : ContinuousOn gammaRatio {t : ℂ | 0 < t.re} := by
  intro t ht
  have ht : 0 < t.re := ht
  have hR : ContinuousAt (fun t : ℂ => Real.Gamma t.re) t :=
    ((Real.differentiableAt_Gamma fun m => by
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      linarith).continuousAt).comp Complex.continuous_re.continuousAt
  have hC : ContinuousAt (fun t : ℂ => ‖Complex.Gamma t‖) t :=
    (Complex.differentiableAt_Gamma t fun m h => by
      have := congrArg Complex.re h; simp at this
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      linarith).continuousAt.norm
  exact (hR.div hC (norm_ne_zero_iff.2 (Complex.Gamma_ne_zero_of_re_pos ht))).continuousWithinAt

/-- The Hasse sum is an entire function. -/
theorem differentiable_hasse :
    Differentiable ℂ fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s := by
  intro s₀
  obtain ⟨i, hi⟩ := exists_nat_gt (1 - s₀.re)
  set c : ℂ := s₀ + i
  have hK : Metric.closedBall c (1 / 2) ⊆ {t : ℂ | 0 < t.re} := fun t ht => by
    have h1 := Complex.abs_re_le_norm (t - c)
    rw [← dist_eq_norm] at h1
    have h2 : dist t c ≤ 1 / 2 := ht
    have hc : c.re = s₀.re + i := by simp [c]
    simp only [Set.mem_setOf_eq, Complex.sub_re] at h1 ⊢
    rw [abs_le] at h1
    linarith [h1.1]
  obtain ⟨A, hA⟩ := (isCompact_closedBall c (1 / 2)).exists_bound_of_continuousOn
    (continuousOn_gammaRatio.mono hK)
  have hU : DifferentiableOn ℂ (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      (Metric.ball s₀ (1 / 2)) := by
    refine Complex.differentiableOn_tsum_of_summable_norm (summable_majorant (2 ^ i * A) i)
      (fun n => ((differentiable_delta n).const_mul _).differentiableOn) Metric.isOpen_ball
      fun n w hw => ?_
    have hwK : w + i ∈ Metric.closedBall c (1 / 2) := by
      rw [Metric.mem_closedBall, dist_add_right]; exact le_of_lt hw
    have hpos : 0 < (w + i).re := hK hwK
    have hb := norm_delta_sub_nat_le hpos i n
    rw [add_sub_cancel_right] at hb
    have hg : gammaRatio (w + i) ≤ A := (le_abs_self _).trans (by simpa using hA _ hwK)
    rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    refine mul_le_mul_of_nonneg_left (hb.trans ?_) (by positivity)
    gcongr
  exact hU.differentiableAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by norm_num)))

/-- **Hasse (1930), Sondow (1994)**: for every `s ≠ 1`,
`Σ_n 2^{−n−1} Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)`. Both sides are
holomorphic on `ℂ \ {1}`, which is connected, and they agree for `Re s > 1`. -/
theorem hasseZetaIdentity : HasseZetaIdentity := by
  intro s hs
  have hU : IsPreconnected ({1}ᶜ : Set ℂ) :=
    (isConnected_compl_singleton_of_one_lt_rank (by simp) _).isPreconnected
  have hopen : IsOpen ({1}ᶜ : Set ℂ) := isOpen_compl_singleton
  have hf : AnalyticOnNhd ℂ (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) {1}ᶜ :=
    differentiable_hasse.differentiableOn.analyticOnNhd hopen
  have hg : AnalyticOnNhd ℂ (fun s => (1 - 2 ^ (1 - s)) * riemannZeta s) {1}ᶜ := by
    refine DifferentiableOn.analyticOnNhd (fun z hz => ?_) hopen
    exact ((differentiableAt_const _).sub ((differentiableAt_const _).sub
      differentiableAt_id |>.const_cpow (Or.inl two_ne_zero))).mul
      (differentiableAt_riemannZeta hz) |>.differentiableWithinAt
  have hev : (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) =ᶠ[nhds (2 : ℂ)]
      fun s => (1 - 2 ^ (1 - s)) * riemannZeta s := by
    have : {s : ℂ | 1 < s.re} ∈ nhds (2 : ℂ) :=
      (isOpen_lt continuous_const Complex.continuous_re).mem_nhds (by norm_num)
    filter_upwards [this] with z hz using (hasSum_hasse_zeta hz).tsum_eq
  have := hf.eqOn_of_preconnected_of_eventuallyEq hg hU (by norm_num) hev hs
  rw [← this]
  exact (hasseConvergesEverywhere s).hasSum

end QOU.Transcendental.Zeta.HasseConvergence
