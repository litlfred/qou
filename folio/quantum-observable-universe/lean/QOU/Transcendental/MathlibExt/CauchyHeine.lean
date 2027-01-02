import QOU.Transcendental.MathlibExt.CauchyHeine.ExistsBorelData
import QOU.Transcendental.MathlibExt.CauchyHeine.FirstSingularity

/-!
# The first singularity of a Borel transform, from sectorial functions

Three functions `L`, `U`, `D` are holomorphic on the left half and on the upper and the lower right
quarter of a punctured disc, with at most a power growth at `0`. On `±iℝ₊` the neighbouring functions
differ by `O(e^{−A/t})`, and on `ℝ₊`

`U(t) − D(t) = κ e^{−a/t} L(−t)`, with `0 < a ≤ A`.

Then `L` has an asymptotic expansion `∑ cₙ τⁿ`. Its Borel transform `B(ζ) = ∑ cₙ₊₁ ζⁿ/n!` converges
for `‖ζ‖ < a`, and near `ζ = a`

`B(ζ) = κ/(2πi) · (c₀/(a − ζ) + B(a − ζ) log (a − ζ)) + (holomorphic)`.

So `κ` is the Stokes constant of the singularity at `a`.

**Why.**
1. Cauchy's formula on the three sectors gives `L(−t)` as an integral over the outer circle and over
   the three rays, with the differences as weights (`cauchy_formula`, after `sector_cauchy`,
   `three_sectors`, `sectors_eq_bdry`). This is the method of Cauchy and Heine.
2. Expanding the Cauchy kernel gives the coefficients `cₙ` as moments of these weights
   (`norm_cauchy_sub_le`), and expanding the exponential gives `B` (`hasSum_borel`).
3. The part of `B` that comes from the circle and from `±iℝ₊` is holomorphic for `‖ζ‖ < A`. The
   other part is the Laplace integral of `L(−t)`, and `L(−t)` is itself a truncated Laplace integral
   of `B` (`cauchy_eq_laplace`). Exchanging the integrals gives the pole and the logarithm
   (`local_structure`).

-- Ref: [fantini-wheeler2024] for the Borel summability of state integrals by steepest descent.

Archimedean step: T3 exists_borel_singularity
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The first singularity of the Borel transform**, from three sectorial functions. -/
theorem exists_borel_singularity {r A a : ℝ} {κ : ℂ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D)
    (haA : a ≤ A) (hκ : ∀ t ∈ Ioc 0 r, U t - D t = κ * exp (-(a / t)) * L (-(t : ℂ))) :
    ∃ (c : ℕ → ℂ) (B : ℂ → ℂ),
      (∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 (r / 2),
        ‖L (-(t : ℂ)) - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) ∧
      DifferentiableOn ℂ B (Metric.ball 0 a) ∧
      (∀ ζ ∈ Metric.ball (0 : ℂ) a, HasSum (fun n : ℕ => c (n + 1) * (ζ ^ n / n.factorial)) (B ζ)) ∧
      ∀ s₀ : ℝ, 0 < s₀ → s₀ < a → s₀ ≤ A - a →
        ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (Metric.ball (a : ℂ) s₀) ∧
          ∀ ζ ∈ Metric.ball (0 : ℂ) a ∩ Metric.ball (a : ℂ) s₀,
            B ζ = κ / (2 * Real.pi * I) * (c 0 / (a - ζ) + B (a - ζ) * log (a - ζ)) + h ζ := by
  obtain ⟨c, B, asy, dB, sB, pB, loc⟩ := exists_borel_data S haA
  refine ⟨c, B, asy, dB, sB, fun s₀ h0 h1 h2 => ?_⟩
  obtain ⟨h, hh, hh'⟩ := loc s₀ h0 h1
  exact first_singularity S haA hκ pB h1 h2 hh hh'

end Complex.CauchyHeine
