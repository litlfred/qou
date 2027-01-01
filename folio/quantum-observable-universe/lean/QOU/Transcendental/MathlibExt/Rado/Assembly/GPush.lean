/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.ExistsG

/-!
# From a cell structure to a triangulation: `G_push`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `G_push`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

variable [Nonempty X]

/-- The map from the realization: on the cone of a cell, the cell map. -/
noncomputable def G (x : C.V → ℝ) : X :=
  (C.exists_G x).choose

theorem G_push (f : C.F) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    C.G (C.push f (Fan.ψ (C.m f) z)) = C.Φ f z := by
  exact ((C.exists_G _).choose_spec f z hz rfl).symm

end CellStructure

end MathlibExt.Rado
