import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsLog

/-!
# `LiWangRegulatorPeriods`, step 39 of 51: `LocalForm.rep`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 LocalForm.rep
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The value of a section near `p` in terms of the local data. -/
theorem LocalForm.rep {S T : Set M} {N : ℕ} {l m : M → ℂ} {Φ : M → ℂ → ℂ} {p : M} {r : ℝ} {q P : ℂ → ℂ} {C : ℂ}
    (D : LocalForm S T N l m Φ p r q P C) (h : FlatOff T N l m Φ) (m0 : ∀ y ∉ S, m y ≠ 0) {w : ℂ} (hw :
        w ∈ ball (chartPoint p) r)
    (hT : w ≠ chartPoint p ∨ p ∉ T) {u : ℂ} (hu : exp u = inChart p m w) :
    Φ ((chartAt ℂ p).symm w) u = C * exp (N * P w / (2 * Real.pi * I)) * inChart p l w ^ (N * turns
        (u - q w)) := by
  have hq := D.eq w hw
  have nT : (chartAt ℂ p).symm w ∉ T := by
    by_cases h1 : w = chartPoint p
    · rw [h1, chartPoint, OpenPartialHomeomorph.left_inv _ (mem_chart_source ℂ _)]; exact hT.resolve_left fun h => h h1
    · exact D.offT w hw h1
  have := h.shift _ nT (q w) hq (turns (u - q w))
  rw [← turns_log (m0 _ (D.off w hw)) hu hq, add_sub_cancel] at this
  rw [this, D.local_eq w hw hT]; rfl

end QOU.MassTheory.LiWangRegulatorPeriods
