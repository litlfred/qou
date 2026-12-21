import QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic.CarlemanDivergence
import QOU.MassTheory.BorelProperTimeMoment
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.PSeries

/-!
# `BorelProperTimeMomentAnalytic`, step 3 of 3: `kernel_moments_eq_schwinger`

Split from `QOU.Transcendental.MassTheory.BorelProperTimeMomentAnalytic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kernel_moments_eq_schwinger
-/


namespace QOU.Archimedean.BorelProperTimeMoment

open MeasureTheory


/-- **The reduction, proved conditionally.** Any kernel satisfying the
hypothesis class is moment-indistinguishable from the unit Schwinger
kernel: every `ds/s`-moment agrees. The remaining gap to
`K_b = e^{−s}` (a.e.) is exactly the classical determinacy step whose
Carleman hypothesis `carleman_divergence` proves — so the conjecture is
reduced to the class's two named hypotheses, nothing else. -/
theorem kernel_moments_eq_schwinger (Kb : ℝ → ℝ)
    [BindingKernelSchwingerRepresentation Kb] (n : ℕ) :
    ∫ s in Set.Ioi (0:ℝ), s ^ (n + 1) * Kb s / s
      = ∫ s in Set.Ioi (0:ℝ), s ^ (n + 1) * Real.exp (-s) / s := by
  rw [BindingKernelSchwingerRepresentation.moments (Kb := Kb) n,
    moment_eq_factorial]


end QOU.Archimedean.BorelProperTimeMoment
