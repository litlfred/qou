import QOU.Transcendental.MathlibExt.KhesinClosed.MeanLink
import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops

/-!
# The unit loops through a random point: `Fam.scatter`

One step towards `scatter_end`; see `RandomLegs.lean`.

Archimedean step: T2 a homothety multiplies volumes by a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν₀ ν : Measure M} {S : Type*}

/-- A family that is spread out at all times is scattered. -/
lemma Fam2.scatter {m : M} {a : S → M → ℝ → M} (h : Fam2 I ν₀ ν m a) (hs : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
    ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν₀ {x | a p x t ∈ A} ≤ C * ν A) :
    Scatter I ν₀ ν a := ⟨h.smooth, h.meas, hs, h.speed, h.equi⟩

/-- A family that is spread out at all times is scattered. -/
lemma Fam.scatter {m : M} {a : S → M → ℝ → M} (h : Fam I ν m a) (hs : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
    ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → ν {x | a p x t ∈ A} ≤ C * ν A) :
    Scatter I ν ν a := Fam2.scatter h hs

end

end MathlibExt.KhesinClosed
