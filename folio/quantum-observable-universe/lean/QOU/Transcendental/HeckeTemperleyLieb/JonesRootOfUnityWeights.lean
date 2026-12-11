import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightTwoCosMulSin
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnity
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityVanish
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityLast
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightNegBetween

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

Archimedean step: T2 `Real.cos`, `Real.sin` (evaluation of the loop value at a root of
unity). The weights themselves are polynomials in `δ`.

This is the finite-level positivity that `rem:rh-fibre-functor-polarisation` compares with
Weil positivity: at each level of the tower positivity is a statement about finitely many
weights, and it holds exactly at the Jones values.

The other archimedean statements of this file are a chain of modules under
`JonesRootOfUnityWeights/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights

open TemperleyLieb.JonesPositivity Real

/-- **Jones positivity on `TL₂` at `q = e^{iπ/m}`, `m ≥ 3`.** -/
theorem tl2_trace_pos_rootOfUnity {m : ℕ} (hm : 3 ≤ m) (x : TL2 ℝ) :
    0 ≤ TL2.tr (2 * cos (π / m)) (TL2.mul (2 * cos (π / m)) x x) := by
  have hm2 : 2 ≤ m := by omega
  have hδ : 0 < 2 * cos (π / m) := by
    have := tlWeight_rootOfUnity_pos hm2 (k := 1) (by omega)
    simpa using this
  refine (TL2.tl2_trace_pos_iff _ hδ (IsUnit.mk0 _ hδ.ne')).2 ?_ x
  rcases Nat.lt_or_ge 3 m with h | h
  · exact (tlWeight_rootOfUnity_pos hm2 (k := 2) h).le
  · have : m = 3 := by omega
    subst this
    have := tlWeight_rootOfUnity_vanish (m := 3) (by norm_num)
    simp at this
    simp [this]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
