import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit
import QOU.Transcendental.MathlibExt.KhesinClosed.Translate
import Mathlib.Geometry.Manifold.Metrizable

/-!
# Khesin's Theorem 2.5 for suitable paths: `piecewise_orb`

One step towards `khesin_paths`; see `PathsTheorem.lean`.

Archimedean step: T3 piecewise_orb
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **Khesin's Theorem 2.5 for suitable paths**: the part of `KhesinTheorem25` without geodesics. -/
def KhesinPaths {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
    (M : Type*) [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (g : ℝ → M → M), IsSetting μ ν ξ g →
    ∃ lam : M × M → ℝ, Integrable lam (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, lam p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      ∃ c : M → M → ℝ → M, IsPathSystem I c ∧ HasLinkingNumbers μ ν g c ∧ LinkingLimit μ ν g c lam

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

lemma piecewise_orb (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (p : ℝ) (x : M) :
    PiecewiseC1 I (orb g p x) 1 := by
  have h1 : ContDiff ℝ 1 fun t : ℝ => p * t := by fun_prop
  exact ⟨∅, fun s t _ _ _ _ => (((isCurve_flow hg x).contMDiff h.smooth h.interior).comp
    h1.contMDiff).contMDiffOn⟩

end

end

end MathlibExt.KhesinClosed
