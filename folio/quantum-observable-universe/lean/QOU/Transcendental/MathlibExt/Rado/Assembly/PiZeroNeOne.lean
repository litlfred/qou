/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushInjective

/-!
# From a cell structure to a triangulation: `π_zero_ne_one`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `π_zero_ne_one`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### Segment coordinates -/

/-- The barycentric weights of the point `π σ t` of a segment, as a function on points. -/
noncomputable def sk (σ : C.S) (t : ℝ) (x : X) : ℝ :=
  (if x = C.π σ 0 then 1 - t else 0) + (if x = C.π σ 1 then t else 0)

theorem π_zero_ne_one (σ : C.S) : C.π σ 0 ≠ C.π σ 1 := fun h =>
  zero_ne_one (C.injOn σ ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ h)

end CellStructure

end MathlibExt.Rado
