import QOU.Transcendental.Zeta.HasseConvergence.NormTailTermLe

/-!
# Convergence of the Hasse–Sondow series, and its value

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

The earlier steps of this file are a chain of modules under `HasseConvergence/`, one
archimedean step each (issue #12834).

Archimedean step: T3 norm_term_le
-/

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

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

namespace QOU.Transcendental.Zeta.HasseConvergence
open Finset MeasureTheory Set Filter

/-! ## The negative integers: the series is a finite sum -/

open HasseNewton in
/-- At `s = −m` the forward difference is the rational `d(n, m)` of `MathlibExt.HasseNewtonZeta`. -/
theorem delta_neg_nat (n m : ℕ) : delta n (-(m : ℂ)) = (d n m : ℂ) := by
  rw [delta_def, QOU.Core.NewtonDifference.fwdDiff, d]; push_cast
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [neg_neg, Complex.cpow_natCast]

end QOU.Transcendental.Zeta.HasseConvergence
