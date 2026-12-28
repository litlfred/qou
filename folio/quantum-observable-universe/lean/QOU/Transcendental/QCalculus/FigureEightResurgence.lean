import QOU.Transcendental.QCalculus.FigureEightResurgence.ExistsIsState
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateSectors
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateLimit
import QOU.Transcendental.MathlibExt.CauchyHeine

/-!
# The Borel singularity and the Stokes constant of the figure-eight knot

-- Ref: [garoufalidis-wheeler-modular], [fantini-wheeler2024].

`J₀(b)` is the state integral of the figure-eight knot at `ζ = 0`, normalised by
`e^{−πi(b² + b⁻² + 3)/6}`, and `V = 2 Cl₂(π/3)` is the hyperbolic volume. For `t = b² → 0+` the product `J₀(√t) e^{V/(2πt)}` has
an asymptotic series `∑ c_n (−t)ⁿ` with `c₀ = 3^{−1/4}`. The theorem says three things about its Borel
transform `B(ζ) = ∑ c_{n+1} ζⁿ/n!`.

* It converges for `|ζ| < V/π`.
* At `ζ = V/π` it has a simple pole plus a logarithm times the same function `B`, up to a holomorphic function.
* The factor in front, the Stokes constant, is exactly `3` (as `3/(2π)`).

*Why.* The exponent of the state integral for real `b` is an integral of hyperbolic functions, and its
largest value on the line through the saddle is `−V/(2πb²)`. For `Im b² > 0` the state integral is a sum of
two products of `q`-series. So the series continues to three sectors: `J₀(√(−τ))` on the left, and
`i(J₀ + J₋₁)(√τ)` and its mirror image on the right, where `J_{±1}` are the values at `ζ = ±1/b`. On the
imaginary axis neighbours differ by `e^{−2π/|τ|}`. On the positive real axis the difference is
`i(2J₀ + J₁ + J₋₁)`, and `J₁ + J₋₁ = J₀` by the second-order equation. So it is `3i J₀`. The general theorem on
such triples (`Complex.CauchyHeine.exists_borel_singularity`) turns the difference into the singularity.

The chain: `RealSeriesLe` … `SeriesBound` (the `q`-series), `IntegralSinhRatio` … `KernelSaddleLine` (the
exponent and the volume), `LineStateEq` … `StateNegLe` (real `b`), `StateConj` … `StateZeroSeries` (symmetries),
`StateCrude` … `StateSectors` (the sectors), `IntegralRatio` … `StateLimit` (the leading coefficient).

Archimedean step: T3 figureEight_borel_singularity
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory

/-- **The first Borel singularity of the figure-eight knot, with Stokes constant `3`.** Here
`volR = V/(2π)`, so `2 * volR = V/π`. -/
theorem figureEight_borel_singularity {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ (c : ℕ → ℂ) (B : ℂ → ℂ),
    c 0 = (((3 : ℝ) ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) ∧
    (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc (0 : ℝ) (1 / 8),
      ‖J0 G (√t : ℝ) * exp (volR / t) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
    DifferentiableOn ℂ B (Metric.ball 0 (2 * volR)) ∧
    (∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR), HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
    ∀ s : ℝ, 0 < s → s < 2 * volR →
      ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball ((2 * volR : ℝ) : ℂ) s) ∧
        ∀ ζ ∈ Metric.ball (0 : ℂ) (2 * volR) ∩ Metric.ball ((2 * volR : ℝ) : ℂ) s,
          B ζ = 3 / (2 * Real.pi) *
            (c 0 / ((2 * volR : ℝ) - ζ) + B ((2 * volR : ℝ) - ζ) * log ((2 * volR : ℝ) - ζ)) + h ζ := by
  obtain ⟨v0, v1⟩ := volR_bounds
  obtain ⟨c, B, asy, dB, sB, sing⟩ := Complex.CauchyHeine.exists_borel_singularity (state_sectors hG)
    (κ := 3 * I) (by linarith) fun t ht => (sec_jump hG ht.1 (by linarith [ht.2])).1
  refine ⟨c, B, ?_, fun N => ?_, dB, sB, fun s s0 s1 => ?_⟩
  · obtain ⟨C, hC⟩ := asy 1
    have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Ioc (0 : ℝ) (1 / 4 / 2) := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (by norm_num : (0 : ℝ) < 1 / 4 / 2))]
        with t h1 h2 using ⟨h1, h2⟩
    have lim : Tendsto (fun t : ℝ => secL G (-(t : ℂ))) (𝓝[>] 0) (𝓝 (c 0)) := by
      rw [tendsto_iff_norm_sub_tendsto_zero]
      have t0 : Tendsto (fun t : ℝ => C * t ^ 1) (𝓝[>] 0) (𝓝 0) := by
        have : Continuous fun t : ℝ => C * t ^ 1 := by fun_prop
        simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
      refine squeeze_zero' (Eventually.of_forall fun t => norm_nonneg _) ?_ t0
      filter_upwards [ev] with t ht
      simpa using hC t ht
    exact tendsto_nhds_unique lim (state_limit hG)
  · obtain ⟨C, hC⟩ := asy N
    refine ⟨C, fun t ht => ?_⟩
    rw [← (sec_jump hG ht.1 (by linarith [ht.2])).2.1]
    exact hC t ⟨ht.1, ht.2.trans (by norm_num)⟩
  · obtain ⟨h, dh, e⟩ := sing s s0 s1 (by linarith)
    refine ⟨h, dh, fun ζ hζ => ?_⟩
    rw [e ζ hζ]
    have : (3 * I / (2 * Real.pi * I) : ℂ) = 3 / (2 * Real.pi) := mul_div_mul_right _ _ I_ne_zero
    rw [this]

end QOU.QCalculus.FigureEightResurgence
