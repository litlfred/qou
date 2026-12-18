import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Jones–Wenzl weights at `q = e^{iπ/m}`: where finite-level positivity stops

`MathlibExt.JonesTLPositivity` defines the Temperley–Lieb block weights
`d₀ = 1`, `d₁ = δ`, `d_{k+2} = δ d_{k+1} - d_k` over an ordered field. At the root of unity
`q = e^{iπ/m}` the loop value is `δ = q + q⁻¹ = 2 cos(π/m)`, and this file evaluates the
weights there:

* `tlWeight_two_cos_mul_sin`: `d_k(2 cos θ) · sin θ = sin((k+1)θ)`, the quantum integer
  `[k+1]_q = sin((k+1)θ)/sin θ`;
* `tlWeight_rootOfUnity_pos`: `d_k > 0` for `k ≤ m - 2`;
* `tlWeight_rootOfUnity_vanish`: `d_{m-1} = 0`, the first negligible block;
* `tlWeight_rootOfUnity_last`: `d_m = -1`;
* `tlWeight_neg_between`: for `π/(m+1) < θ < π/m`, `d_m(2 cos θ) < 0`. So between two
  consecutive Jones values some weight is negative and the trace on `TL_m` is not positive:
  the finite-level shadow of Jones's index theorem, `δ² ∈ {4 cos²(π/m)} ∪ [4, ∞)`
  (Jones 1983);
* `tl2_trace_pos_rootOfUnity`: for `m ≥ 3` the Markov trace on `TL₂(2 cos(π/m))` is positive.

Archimedean step: T2 tlWeight_two_cos_mul_sin (the marker formerly named `Real.cos`, now in the chain), `Real.sin` (evaluation of the loop value at a root of
unity). The weights themselves are polynomials in `δ`.

This is the finite-level positivity that `rem:rh-fibre-functor-polarisation` compares with
Weil positivity: at each level of the tower positivity is a statement about finitely many
weights, and it holds exactly at the Jones values.

The other archimedean statements of this file are one per module in the `JonesRootOfUnityWeights/` chain; import `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.Tl2TracePosRootOfUnity` for all of them.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **`d_k(2 cos θ) sin θ = sin((k + 1) θ)`.** -/
theorem tlWeight_two_cos_mul_sin (θ : ℝ) (k : ℕ) :
    tlWeight (2 * cos θ) k * sin θ = sin ((k + 1) * θ) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp
    | 1, _ => simp; rw [show (1 + 1) * θ = 2 * θ by ring, sin_two_mul]; ring
    | k + 2, ih =>
      rw [tlWeight_succ_succ, sub_mul, mul_assoc, ih (k + 1) (by omega), ih k (by omega)]
      push_cast
      have e1 : ((k : ℝ) + 2 + 1) * θ = ((k : ℝ) + 1 + 1) * θ + θ := by ring
      have e2 : ((k : ℝ) + 1) * θ = ((k : ℝ) + 1 + 1) * θ - θ := by ring
      rw [e1, e2, sin_add, sin_sub]
      ring

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
