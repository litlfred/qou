import QOU.Core.NewtonDifference
import QOU.Core.NewtonDifferencePower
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

Archimedean step: T2 mellin_kernel (the marker formerly named `QOU.Transcendental.Zeta.HasseConvergence.hasseConvergesEverywhere`, now in the chain)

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

**The Mellin transform, kept for `HasseFractionalDividedPower`.** The Newton kernel
`e^{−t}(1 − e^{−t})^n` has Mellin transform `Γ(s) Δ_n(s)` (`mellin_kernel`). It is used only by
Ramanujan's master theorem in `HasseFractionalDividedPower`; it is not on the path to
convergence, to the identity, or to the continuation (`ContinuationBoundary` (H1) is Sondow's
bound). The earlier Mellin-route proofs, including the uniform bound
`‖Δ_n(s)‖ ≤ Γ(Re s)/‖Γ(s)‖`, are in the Recycle Bin (fsh-guts,
`retired-lean/hasse-mellin-route-2026-12-07`).

The other archimedean statements of this file are one per module in the `HasseConvergence/` chain; import `QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity` for all of them.
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-- The complex power sequences `k ↦ (k+1)^{−s}`: the realisation of
`QOU.Core.NewtonDifferencePower.PowerSequence` over `ℂ`. -/
noncomputable instance powerSequence : QOU.Core.NewtonDifferencePower.PowerSequence ℂ where
  seq s k := ((k : ℂ) + 1) ^ (-s)
  seq_zero s := by simp
  seq_shift s k := by
    have hx : ((k : ℂ) + 1) ≠ 0 := by norm_cast
    show ((k : ℂ) + 1) ^ (-(s - 1)) = ((k : ℂ) + 1) * ((k : ℂ) + 1) ^ (-s)
    rw [show -(s - 1) = 1 + -s by ring, Complex.cpow_add _ _ hx, Complex.cpow_one]

/-- The `n`-th forward difference of `k ↦ (k+1)^{−s}` at `0`. -/
noncomputable abbrev delta (n : ℕ) (s : ℂ) : ℂ := QOU.Core.NewtonDifferencePower.delta n s

/-- **Realisation lemma**: `Δ_n(s)` is the forward difference of `k ↦ (k+1)^{−s}`. -/
theorem delta_def (n : ℕ) (s : ℂ) :
    delta n s = QOU.Core.NewtonDifference.fwdDiff n fun k : ℕ => ((k : ℂ) + 1) ^ (-s) := rfl

export QOU.Core.NewtonDifferencePower (delta_zero delta_succ_sub_one)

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
  rw [← H.tsum_eq, tsum_eq_sum (s := range (n + 1)), delta_def,
    QOU.Core.NewtonDifference.fwdDiff, Finset.mul_sum]
  · refine Finset.sum_congr rfl fun k _ => ?_
    push_cast
    rw [Complex.cpow_neg, div_eq_mul_inv]; ring
  · intro k hk; simp [hz k hk]

/-! ## The negative integers: the series is a finite sum -/

open HasseNewton in
/-- At `s = −m` the forward difference is the rational `d(n, m)` of `MathlibExt.HasseNewtonZeta`. -/
theorem delta_neg_nat (n m : ℕ) : delta n (-(m : ℂ)) = (d n m : ℂ) := by
  rw [delta_def, QOU.Core.NewtonDifference.fwdDiff, d]; push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [neg_neg, Complex.cpow_natCast]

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

/-- **The tail term bound, by the triangle inequality** (no analysis): if `‖b_i(w)‖ ≤ M_i`
then `‖2^{−j−k−1} Δ_{j+k}(w)‖ ≤ 2^{−k} · 2^{−j−1} Σ_{i ≤ j} C(j,i) M_i`, since
`Δ_{j+k}(w) = Δ_j b(w)`. -/
theorem norm_term_le (k : ℕ) {w : ℂ} {M : ℕ → ℝ} (hb : ∀ i, ‖tailTerm k w i‖ ≤ M i) (j : ℕ) :
    ‖(1 / 2 : ℂ) ^ (j + k + 1) * delta (j + k) w‖
      ≤ (1 / 2 : ℝ) ^ k * ((1 / 2 : ℝ) ^ (j + 1) *
        ∑ i ∈ Finset.range (j + 1), (j.choose i : ℝ) * M i) := by
  have hd : delta (j + k) w = QOU.Core.NewtonDifference.fwdDiff j (tailTerm k w) := by
    rw [delta_def, QOU.Core.NewtonDifference.fwdDiff_add]
    refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) j) (funext fun i => ?_)
    simp only [tailTerm]
    refine congrArg (QOU.Core.NewtonDifference.fwdDiff (R := ℂ) k) (funext fun l => ?_)
    push_cast; ring_nf
  rw [hd, show j + k + 1 = k + (j + 1) by omega, pow_add, mul_assoc, norm_mul, norm_mul,
    norm_pow, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  refine mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_ (by positivity)) (by positivity)
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left (hb i) (by positivity)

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

end QOU.Transcendental.Zeta.HasseConvergence
