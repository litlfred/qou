import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.ExistsMidLimit

/-!
# The mean linking number of long orbits

There are legs, a middle point and one integrable function `Q` with integral `∫ α(ξ)`, such that for
almost all large times almost all pairs of orbits, closed through the middle point, have a linking
number, and these numbers, divided by the product of the times, converge to `Q` in `L¹`
(`exists_unit_limit`).

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- **The mean linking number of long orbits.** -/
theorem exists_unit_limit [SimplyConnectedSpace M] [IsFiniteMeasure ν] {ξ : Field I M}
    {g : ℝ → M → M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    ∃ (c : M → M → ℝ → M) (Q : M × M → ℝ), IsPathSystem I c ∧ Integrable Q (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, Q p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      (∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n,
        Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n) ∧
      ∀ N : ℝ × ℝ → M × M → ℝ, (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ,
        Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n → N T p = n) →
        (∀ᶠ T in large, AEStronglyMeasurable (N T) (ν.prod ν)) ∧
          Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N T p / (T.1 * T.2) - Q p) large
            (𝓝 0) := by
  obtain ⟨k, ρ, A, B, Q, -, -, h1⟩ := exists_mid_limit h hν hg
  exact ⟨midPath k ρ A B, Q, h1⟩

end

end MathlibExt.KhesinClosed
