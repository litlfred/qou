import QOU.Transcendental.QCalculus.FigureEightResurgence.ExistsIsState
import QOU.Transcendental.QCalculus.FigureEightResurgence.AllSingularities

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
such triples (`Complex.CauchyHeine.exists_further_singularities`) turns the difference into the singularity.

The chain: `RealSeriesLe` … `SeriesBound` (the `q`-series), `IntegralSinhRatio` … `KernelSaddleLine` (the
exponent and the volume), `LineStateEq` … `StateNegLe` (real `b`), `StateConj` … `StateZeroSeries` (symmetries),
`StateCrude` … `StateSectors` (the sectors), `IntegralRatio` … `StateLimit` (the leading coefficient).

`AllSingularities` has the stronger theorem, with all singularities in the upper half plane. The jump on the imaginary
axis is known to all orders (`StateStokes`, `SecStokes`), and its coefficients are those of two integer power series
(`EvalsEisenstein` … `StokesRatio`, with `QCalculus.FigureEightJumpSeries` and `QCalculus.FigureEightJumpConstants`).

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
  obtain ⟨c, B, Φ, c0, asy, dB, sB, -, -, -, loc, dec⟩ := figureEight_borel_singularities hG
  obtain ⟨v0, v1⟩ := volR_bounds
  refine ⟨c, B, c0, asy, dB, sB, fun s s0 s1 => ?_⟩
  obtain ⟨h, dh, e⟩ := loc s s0 s1
  obtain ⟨H, dH, eH⟩ := dec 0
  have near : ∀ ζ ∈ Metric.ball ((2 * volR : ℝ) : ℂ) s, ((2 * volR : ℝ) : ℂ) - ζ ∈ Metric.ball (0 : ℂ) s := fun ζ hζ => by
    rw [mem_ball_zero_iff, ← norm_neg, neg_sub]; exact mem_ball_iff_norm.1 hζ
  refine ⟨fun ζ => H ζ + 3 / (2 * Real.pi) * h ((2 * volR : ℝ) - ζ), (dH.mono fun ζ hζ => ?_).add
    ((dh.comp (by fun_prop) near).const_mul _), fun ζ hζ => ?_⟩
  · have im : |ζ.im| < 3 := by
      have := (abs_im_le_norm (((2 * volR : ℝ) : ℂ) - ζ)).trans_lt (mem_ball_zero_iff.1 (near ζ hζ))
      rw [sub_im, ofReal_im, zero_sub, abs_neg] at this
      linarith
    have := Real.pi_gt_three
    obtain ⟨i1, i2⟩ := abs_lt.1 im
    exact ⟨i1, by push_cast; linarith⟩
  · have re : 0 < (((2 * volR : ℝ) : ℂ) - ζ).re := by
      have := (abs_re_le_norm ζ).trans_lt (mem_ball_zero_iff.1 hζ.1)
      rw [sub_re, ofReal_re]; linarith [le_abs_self ζ.re]
    have eq := eH ζ hζ.1
    rw [Finset.sum_range_zero, add_zero, e _ (near ζ hζ.2) (Or.inl re)] at eq
    rw [eq]; ring

end QOU.QCalculus.FigureEightResurgence
