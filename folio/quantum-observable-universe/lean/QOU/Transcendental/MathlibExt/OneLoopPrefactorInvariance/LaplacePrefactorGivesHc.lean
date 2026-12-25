import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.SaddleForcesCot
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `OneLoopPrefactorInvariance`: the saddle hypothesis `hc` is the leading Laplace term (bean `fybg`)

`OneLoopPrefactorInvariance` takes the saddle relation as a hypothesis:

    hc : c² · |cot θ| = (2 sin θ)².

Bean `fybg` asks to derive it from the four analytic pieces behind `c_σ(4₁)`. This module does
the **algebraic half**, and names exactly what is left.

The doubled Kashaev log-sum (`kashaev_log_sum_asymptotic`, `kashaev_factor_eq_sin_sq`) gives
`log g_k = −(2N/π)Λ(θ) + log(2N sin θ) + O(1/N)` at `θ = kπ/N`. Laplace's method, with the
Riemann-sum Jacobian `N/π` (one `k` step is `dθ = π/N`) and the Hessian
`κ_N = (2N/π)·|Λ''(θ*)| = (2N/π)·|cot θ*|` (`Λ'' = −cot`, in-repo as `hasDerivAt_Lob`), has the
leading term

    L_N = (N/π) · e^{−(2N/π)Λ(θ*)} · (2N sin θ*) · √(2π/κ_N).

* `laplace_prefactor_gives_hc`, first half: `(N/π) · (2N s) · √(2π/((2N/π)·|κ|)) = N^{3/2} · 2s/√|κ|`.
  The two `π`s cancel: the Gaussian's `2π` and the Jacobian's `1/π` are one period in and one
  out (period weight 0, compare `QOU.EightfoldWay.PeriodWeightGrading`).
* second half: so if `c_σ` is **defined** as `N^{−3/2} e^{(2N/π)Λ(θ*)} L_N`,
  then `c² · |cot θ*| = (2 sin θ*)²`. That is exactly `hc`.
* With the saddle `θ* ∈ (π/2, π)`, `2 sin θ* = 1`
  (`saddle_forces_cot`), `hc` gives `c⁴ = 1/3` through the existing chain, i.e. `c_σ(4₁) = 3^{−1/4}`.

**What is left for `fybg`.** One analytic statement: `Σ_k g_k = e^{−(2N/π)Λ(θ*)}·L_N·(1 + o(1))`.
That is Laplace's method for a **non-quadratic** potential. `hasSum_gaussian_theta_tilt` (B) is
exact for the quadratic part only, so the cubic Taylor remainder of `Λ` at `θ*` still needs a
bound (a Taylor estimate on `Λ'''` near `θ*`, plus the tails away from `θ*`). With that, `hc`
holds as a theorem with `c_σ` the limit of `N^{−3/2} e^{(2N/π)Λ(θ*)} Σ_k g_k`.

Archimedean step: T3 laplace_prefactor_gives_hc
-/

namespace OneLoopPrefactorInvariance
open Real

/-- **The leading Laplace prefactor gives `hc`.** First,
`(N/π)·(2Ns)·√(2π/((2N/π)|κ|)) = N^{3/2}·(2s/√|κ|)` (the two `π`s cancel). Second, the
normalised prefactor `c = 2s/√|κ|` satisfies `c²·|κ| = (2s)²`; with `s = sin θ*`,
`κ = cot θ*` this is the hypothesis `hc` of `OneLoopPrefactorInvariance`, which with
`saddle_forces_cot` gives `c⁴ = 1/3` at the `4₁` saddle. -/
theorem laplace_prefactor_gives_hc (N s κ c : ℝ) (hN : 0 < N) (hκ : κ ≠ 0)
    (hc : c = 2 * s / Real.sqrt |κ|) :
    (N / π) * (2 * N * s) * Real.sqrt (2 * π / ((2 * N / π) * |κ|)) =
        N * Real.sqrt N * c ∧
      c ^ 2 * |κ| = (2 * s) ^ 2 := by
  have hpi : 0 < π := Real.pi_pos
  have hk : 0 < |κ| := abs_pos.mpr hκ
  refine ⟨?_, ?_⟩
  · have hinner : 2 * π / ((2 * N / π) * |κ|) = (π / Real.sqrt (N * |κ|)) ^ 2 := by
      rw [div_pow, Real.sq_sqrt (by positivity)]
      field_simp
    rw [hc, hinner, Real.sqrt_sq (by positivity), Real.sqrt_mul hN.le]
    have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hN
    have hsk : 0 < Real.sqrt |κ| := Real.sqrt_pos.mpr hk
    field_simp
    rw [Real.sq_sqrt hN.le]
    ring
  · rw [hc, div_pow, Real.sq_sqrt hk.le]
    field_simp

end OneLoopPrefactorInvariance
