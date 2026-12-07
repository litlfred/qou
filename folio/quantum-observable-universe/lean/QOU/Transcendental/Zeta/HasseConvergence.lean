import QOU.Core.NewtonDifference
import QOU.Transcendental.Core.EulerTransform
import QOU.Transcendental.Zeta.SondowBound
import QOU.Transcendental.Core.HasseControl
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

**The idea (Sondow 1994, §3).** Differences compose: `Δ_{j+k} = Δ_j ∘ Δ_k`
(`QOU.Core.NewtonDifference.fwdDiff_add`, pure algebra). The inner difference
`b_i(s) = Δ_k (l ↦ (i+1+l)^{−s})` obeys one elementary bound,
`‖b_i(s)‖ ≤ ∏_{l<k} ‖s + l‖ · (i+1)^{−(Re s + k)}`
(`QOU.Transcendental.Zeta.SondowBound`, the fundamental theorem of calculus `k` times). For
`Re s + k > 1` the sequence `b(s)` is absolutely summable, and Euler's transform
(`QOU.Transcendental.Core.EulerTransform`) sums the tail of the Hasse series. No Γ-function,
no Mellin transform, and no growth bound in `n` on `Δ_n(s)` enters convergence, the value for
`Re s > 1`, or entireness.

**Results** (sorry-free, no new axioms):
* `hasSum_hasse_tail`: `Σ_j 2^{−j−1} Δ_{j+k}(s) = Σ_i (−1)^i b_i(s)` for `Re s + k > 1`.
* `hasseConvergesEverywhere`: the series converges for every `s ∈ ℂ`.
* `hasSum_hasse_zeta`: for `Re s > 1` the series sums to `(1 − 2^{1−s}) ζ(s)`: Euler's
  transform of `Σ_k (−1)^k (k+1)^{−s}` (Dirichlet `η`), and `η = (1 − 2^{1−s}) ζ`.
* `hasSum_hasse_neg_nat`: at `s = −m` the series is a finite sum, with value
  `(1 − 2^{1+m}) ζ(−m)`.
* `differentiable_hasse`: its sum is entire (Sondow's bound is uniform on balls).
* `hasseZetaIdentity`: it equals `(1 − 2^{1−s}) ζ(s)` for every `s ≠ 1`, by the identity
  principle on the connected set `ℂ \ {1}`.
* `delta_succ_sub_one`: the shift recurrence `Δ_n(s − 1) = (n+1) Δ_n(s) − n Δ_{n−1}(s)`.

**The Mellin bound, kept for `ContinuationBoundary`.** The Newton kernel
`e^{−t}(1 − e^{−t})^n` has Mellin transform `Γ(s) Δ_n(s)` (`mellin_kernel`), so
`‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖` uniformly in `n` for `Re s > 0` (`norm_delta_le`). This is the
(H1) strip estimate of `QOU.Transcendental.Zeta.ContinuationBoundary` and the Mellin step of
`HasseFractionalDividedPower`; it is no longer on the path to convergence or to the identity.
The earlier Mellin-route proofs are in the Recycle Bin (fsh-guts).
-/

namespace QOU.Transcendental.Zeta.HasseConvergence

open Finset MeasureTheory Set Filter

/-- The `n`-th forward difference of `k ↦ (k+1)^{−s}` at `0`. -/
noncomputable def delta (n : ℕ) (s : ℂ) : ℂ :=
  QOU.Core.NewtonDifference.fwdDiff n fun k : ℕ => ((k : ℂ) + 1) ^ (-s)

/-- The Newton kernel `e^{−t}(1 − e^{−t})^n`. -/
noncomputable def kernel (n : ℕ) (t : ℝ) : ℝ := Real.exp (-t) * (1 - Real.exp (-t)) ^ n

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
    have hx : ∀ k : ℕ, Real.exp (-((k : ℝ) + 1) * t) = Real.exp (-t) ^ (k + 1) := fun k => by
      rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
    have := QOU.Core.NewtonDifference.newtonKernel_expand n (Real.exp (-t))
    simp only [← hx] at this
    rw [show kernel n t = QOU.Core.NewtonDifference.newtonKernel n (Real.exp (-t)) from rfl,
      ← this]; push_cast; rfl
  have hsum : Summable fun k : ℕ => ‖(-1 : ℂ) ^ k * (n.choose k : ℂ)‖ / ((k : ℝ) + 1) ^ s.re :=
    summable_of_ne_finset_zero (s := range (n + 1)) fun k hk => by simp [hz k hk]
  have H := hasSum_mellin hp hs hF hsum
  rw [← H.tsum_eq, tsum_eq_sum (s := range (n + 1)), delta,
    QOU.Core.NewtonDifference.fwdDiff, Finset.mul_sum]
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
    Complex.one_re, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ kernel n t from QOU.Core.NewtonDifference.newtonKernel_nonneg n
      (Real.exp_pos _).le (Real.exp_le_one_iff.2 (neg_nonpos.2 (le_of_lt ht)))), mul_comm]
  exact mul_le_mul_of_nonneg_right (QOU.Core.NewtonDifference.newtonKernel_le n (Real.exp_pos _).le
    (Real.exp_le_one_iff.2 (neg_nonpos.2 (le_of_lt ht)))) (Real.rpow_nonneg ht.le _)

/-- **Explicit bound on the forward differences**: `‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖`, uniformly
in `n`, for `Re s > 0`. -/
theorem norm_delta_le (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    ‖delta n s‖ ≤ Real.Gamma s.re / ‖Complex.Gamma s‖ := by
  have hG : 0 < ‖Complex.Gamma s‖ := norm_pos_iff.2 (Complex.Gamma_ne_zero_of_re_pos hs)
  rw [le_div_iff₀ hG, mul_comm, ← norm_mul]
  exact norm_Gamma_mul_delta_le n hs


/-! ## The negative integers: the series is a finite sum -/

open HasseNewton in
/-- At `s = −m` the forward difference is the rational `d(n, m)` of `MathlibExt.HasseNewtonZeta`. -/
theorem delta_neg_nat (n m : ℕ) : delta n (-(m : ℂ)) = (d n m : ℂ) := by
  rw [delta, QOU.Core.NewtonDifference.fwdDiff, d]; push_cast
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


/-! ## The Sondow route: one elementary bound and Euler's transform

Sondow (Proc. AMS 120 (1994) 421–424, §3). Write `b_i(s) = Δ_k (l ↦ (i + 1 + l)^{−s})`. Then
`Δ_{j+k}(s) = Δ_j b(s)` (`QOU.Core.NewtonDifference.fwdDiff_add`), and Sondow's bound
(`QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le`, the fundamental theorem of calculus
`k` times) gives `‖b_i(s)‖ ≤ ∏_{l<k} ‖s + l‖ · (i+1)^{−(Re s + k)}`. Once `Re s + k > 1`, `b(s)` is
absolutely summable, and Euler's transform
(`QOU.Transcendental.Core.EulerTransform.hasSum_euler`) sums the tail of the Hasse series:
`Σ_j 2^{−j−1} Δ_{j+k}(s) = Σ_i (−1)^i b_i(s)`. No Γ-function, no Mellin transform, and no
growth bound in `n` on `Δ_n(s)` is used. -/

/-- The inner difference `b_i(s) = Δ_k (l ↦ (i + 1 + l)^{−s})`. -/
noncomputable def tailTerm (k : ℕ) (s : ℂ) (i : ℕ) : ℂ :=
  QOU.Core.NewtonDifference.fwdDiff k fun l : ℕ => (((((i : ℝ) + 1) + l : ℝ)) : ℂ) ^ (-s)

/-- **Sondow's bound, Hasse form.** For `Re s + k ≥ 0`,
`‖b_i(s)‖ ≤ ∏_{l<k} ‖s + l‖ · (i+1)^{−(Re s + k)}`. -/
theorem norm_tailTerm_le (k : ℕ) {s : ℂ} (hk : 0 ≤ s.re + k) (i : ℕ) :
    ‖tailTerm k s i‖ ≤ (∏ l ∈ range k, ‖s + l‖) * ((i : ℝ) + 1) ^ (-(s.re + k)) :=
  QOU.Transcendental.Zeta.SondowBound.norm_fwdDiff_cpow_le k (by positivity) hk

/-- **The tail of the Hasse series** (Sondow's continuation formula). For `Re s + k > 1`,
`Σ_j 2^{−j−1} Δ_{j+k}(s) = Σ_i (−1)^i b_i(s)`, with `b_i(s)` absolutely summable. -/
theorem hasSum_hasse_tail (k : ℕ) {s : ℂ} (hk : 1 < s.re + k) :
    HasSum (fun j : ℕ => (1 / 2 : ℂ) ^ (j + 1) * delta (j + k) s)
      (∑' i, (-1 : ℂ) ^ i * tailTerm k s i) := by
  have hsum : Summable fun i : ℕ => ‖tailTerm k s i‖ := by
    have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-(s.re + k)) :=
      ((Real.summable_one_div_nat_add_rpow 1 (s.re + k)).2 hk).congr fun i => by
        rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
    exact (hp.mul_left _).of_nonneg_of_le (fun _ => norm_nonneg _)
      (norm_tailTerm_le k (by linarith) )
  convert QOU.Transcendental.Core.EulerTransform.hasSum_euler hsum using 2 with j
  rw [delta, QOU.Core.NewtonDifference.fwdDiff_add]
  refine congrArg (fun F : ℕ → ℂ => (1 / 2 : ℂ) ^ (j + 1) * QOU.Core.NewtonDifference.fwdDiff j F)
    (funext fun i => ?_)
  simp only [tailTerm]
  refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
  push_cast
  ring_nf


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
`Σ_n 2^{−n−1} Σ_{k ≤ n} (−1)^k C(n,k) (k+1)^{−s} = (1 − 2^{1−s}) ζ(s)`. Euler's transform of the
absolutely convergent alternating series `Σ_k (−1)^k (k+1)^{−s}`. -/
theorem hasSum_hasse_zeta {s : ℂ} (hs : 1 < s.re) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) := by
  have h := hasSum_hasse_tail 0 (s := s) (by simpa using hs)
  simp only [add_zero] at h
  convert h using 1
  rw [← (hasSum_alternating_zeta hs).tsum_eq]
  refine tsum_congr fun i => ?_
  simp only [tailTerm, QOU.Core.NewtonDifference.fwdDiff_zero, CharP.cast_eq_zero, add_zero]
  rw [Complex.cpow_neg, div_eq_mul_inv]
  push_cast
  rfl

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


/-! ## Convergence for every `s` -/

theorem delta_zero (s : ℂ) : delta 0 s = 1 := by
  simp [delta, QOU.Core.NewtonDifference.fwdDiff_zero]

/-- **The shift recurrence**: `Δ_{m+1}(s − 1) = (m+2) Δ_{m+1}(s) − (m+1) Δ_m(s)`. -/
theorem delta_succ_sub_one (m : ℕ) (s : ℂ) :
    delta (m + 1) (s - 1) = (m + 2 : ℂ) * delta (m + 1) s - (m + 1 : ℂ) * delta m s := by
  have hp : ∀ k : ℕ, ((k : ℂ) + 1) ^ (-(s - 1)) = ((k : ℂ) + 1) * ((k : ℂ) + 1) ^ (-s) := fun k => by
    have hx : ((k : ℂ) + 1) ≠ 0 := by norm_cast
    rw [show -(s - 1) = 1 + -s by ring, Complex.cpow_add _ _ hx, Complex.cpow_one]
  have := QOU.Core.NewtonDifference.fwdDiff_shift_mul (R := ℂ) m fun k : ℕ => ((k : ℂ) + 1) ^ (-s)
  simpa only [delta, hp, show ((m : ℂ) + 2) = (m + 2 : ℂ) from rfl] using this

/-- The constant `Γ(Re t)/‖Γ(t)‖` of the uniform bound. -/
noncomputable def gammaRatio (t : ℂ) : ℝ := Real.Gamma t.re / ‖Complex.Gamma t‖

/-- **The Hasse–Sondow series converges for every complex `s`**: choose `k` with
`Re s + k > 1`; the tail from `k` on is Euler's transform of an absolutely summable sequence
(`hasSum_hasse_tail`), and the first `k` terms are a finite sum. -/
theorem hasseConvergesEverywhere : HasseConvergesEverywhere := fun s => by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 - s.re)
  refine (summable_nat_add_iff k).1 ?_
  refine ((hasSum_hasse_tail k (s := s) (by linarith)).summable.mul_left ((1 / 2 : ℂ) ^ k)).congr
    fun j => ?_
  rw [show j + k + 1 = (j + 1) + k by omega, pow_add]; ring

/-! ## The identity for all `s ≠ 1`, by analytic continuation -/

theorem differentiable_delta (n : ℕ) : Differentiable ℂ (delta n) := by
  unfold delta
  refine Differentiable.fun_sum fun k _ => (differentiable_const _).mul
    (differentiable_id.neg.const_cpow (Or.inl ?_))
  norm_cast

/-- `Γ(Re t)/‖Γ(t)‖` is continuous on the right half-plane (used by `ContinuationBoundary`). -/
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

/-- The Hasse sum is an entire function. On the ball of radius `1/2` about `s₀`, fix `k` with
`Re s₀ − 1/2 + k > 1`. The first `k` terms are entire; the tail is `2^{−k}` times Euler's
transform of `b(s)`, and Sondow's bound dominates it uniformly on the ball by the Euler transform
of `A (i+1)^{−c}`, `c = Re s₀ − 1/2 + k`, `A = ∏_{l<k} (‖s₀‖ + 1 + l)`. -/
theorem differentiable_hasse :
    Differentiable ℂ fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s := by
  intro s₀
  obtain ⟨k, hk⟩ := exists_nat_gt (3 / 2 - s₀.re)
  set c : ℝ := s₀.re - 1 / 2 + k with hc
  set A : ℝ := ∏ l ∈ range k, (‖s₀‖ + 1 + l) with hA
  set M : ℕ → ℝ := fun i => A * ((i : ℝ) + 1) ^ (-c) with hM
  have hM0 : ∀ i, 0 ≤ M i := fun i => mul_nonneg (prod_nonneg fun _ _ => by positivity)
    (by positivity)
  -- the uniform majorant `u j = 2^{−k} 2^{−j−1} Σ_{i≤j} C(j,i) M i` is summable
  set u : ℕ → ℝ := fun j => (1 / 2 : ℝ) ^ k *
    ((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ range (j + 1), (j.choose i : ℝ) * M i) with hu
  have hus : Summable u := by
    have hMs : Summable fun i : ℕ => ‖(-1 : ℂ) ^ i * (M i : ℂ)‖ := by
      have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-c) :=
        ((Real.summable_one_div_nat_add_rpow 1 c).2 (by rw [hc]; linarith)).congr fun i => by
          rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
      refine (hp.mul_left A).congr fun i => ?_
      rw [norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonneg (hM0 i)]
    have hterm : ∀ j : ℕ, (1 / 2 : ℂ) ^ (j + 1) *
        QOU.Core.NewtonDifference.fwdDiff j (fun i => (-1 : ℂ) ^ i * (M i : ℂ))
        = (((1 / 2 : ℝ) ^ (j + 1) * ∑ i ∈ range (j + 1), (j.choose i : ℝ) * M i : ℝ) : ℂ) := by
      intro j
      rw [QOU.Core.NewtonDifference.fwdDiff]
      push_cast
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      have : (-1 : ℂ) ^ i * (-1 : ℂ) ^ i = 1 := by rw [← mul_pow]; norm_num
      linear_combination ((1 / 2 : ℂ) ^ (j + 1) * (j.choose i : ℂ) * (M i : ℂ)) * this
    have hE := (QOU.Transcendental.Core.EulerTransform.hasSum_euler hMs).summable
    simp only [hterm] at hE
    exact (Complex.summable_ofReal.1 hE).mul_left _
  -- the bound on the ball
  have hball : ∀ w ∈ Metric.ball s₀ (1 / 2), ∀ j : ℕ,
      ‖(1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) w‖ ≤ u j := fun w hw j => by
    have hwd : ‖w - s₀‖ < 1 / 2 := by rw [← dist_eq_norm]; exact hw
    have hre : s₀.re - 1 / 2 ≤ w.re := by
      have := Complex.abs_re_le_norm (w - s₀)
      rw [Complex.sub_re, abs_le] at this; linarith [this.1]
    have hwk : 0 ≤ w.re + k := by linarith
    have hP : ∏ l ∈ range k, ‖w + l‖ ≤ A := by
      refine prod_le_prod (fun _ _ => norm_nonneg _) fun l _ => ?_
      have h1 : ‖w‖ ≤ ‖s₀‖ + 1 := by
        have := norm_le_norm_add_norm_sub' w s₀; linarith
      calc ‖w + l‖ ≤ ‖w‖ + ‖(l : ℂ)‖ := norm_add_le _ _
        _ ≤ ‖s₀‖ + 1 + l := by rw [Complex.norm_natCast]; linarith
    have hb : ∀ i : ℕ, ‖tailTerm k w i‖ ≤ M i := fun i => by
      refine (norm_tailTerm_le k hwk i).trans ?_
      refine mul_le_mul hP (Real.rpow_le_rpow_of_exponent_le (by
        have : (0 : ℝ) ≤ i := Nat.cast_nonneg i; linarith) (by rw [hc]; linarith))
        (by positivity) (prod_nonneg fun _ _ => by positivity)
    have hd : delta (j + k) w = QOU.Core.NewtonDifference.fwdDiff j (tailTerm k w) := by
      rw [delta, QOU.Core.NewtonDifference.fwdDiff_add]
      refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) j) (funext fun i => ?_)
      simp only [tailTerm]
      refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
      push_cast; ring_nf
    rw [hd, show j + k + 1 = k + (j + 1) by omega, pow_add, mul_assoc, norm_mul, norm_mul,
      norm_pow, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
    simp only [hu]
    refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (by positivity)) (by positivity)
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_natCast]
    exact mul_le_mul_of_nonneg_left (hb i) (by positivity)
  -- split off the first `k` terms
  have hsplit : (fun s => ∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * delta n s) = fun s =>
      ∑ n ∈ range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
        ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s := by
    funext s
    exact ((hasseConvergesEverywhere s).sum_add_tsum_nat_add k).symm
  have hU : DifferentiableOn ℂ (fun s => ∑ n ∈ range k, (1 / 2 : ℂ) ^ (n + 1) * delta n s +
      ∑' j : ℕ, (1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) s) (Metric.ball s₀ (1 / 2)) := by
    refine DifferentiableOn.add ?_ ?_
    · exact (Differentiable.fun_sum fun n _ =>
        (differentiable_delta n).const_mul _).differentiableOn
    · exact Complex.differentiableOn_tsum_of_summable_norm hus
        (fun j => ((differentiable_delta (j + k)).const_mul _).differentiableOn)
        Metric.isOpen_ball fun j w hw => hball w hw j
  rw [hsplit]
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
