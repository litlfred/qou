/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushInjective
import MathlibExt.Rado.SegmentWeights

/-!
# From a cell structure to a triangulation: segment coordinates `sk`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`. It holds only the definition `sk`:
the barycentric weights `MathlibExt.Rado.segWeight` of the family of segments `C.π`. Their
lemmas use no analysis and are stated over any ring in `MathlibExt.Rado.SegmentWeights`
(`segWeight_start`, `segWeight_end`, `segWeight_of_end`, `segWeight_eq_of_apply_eq`,
`apply_eq_of_segWeight`); the two ends of a segment differ by
`apply_zero_ne_apply_one_of_injOn (C.injOn σ)`.
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### Segment coordinates -/

/-- The barycentric weights of the point `π σ t` of a segment, as a function on points. -/
noncomputable def sk (σ : C.S) (t : ℝ) (x : X) : ℝ := segWeight C.π σ t x

end CellStructure

end MathlibExt.Rado
