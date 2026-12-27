import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.TwoLe

/-!
# Uniform bounds for the solutions of the geodesic equation: `three_le`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 three_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

section three

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

omit [FiniteDimensional ℝ E] in
lemma three_le (T : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) (u v w : E) :
    |T u v w| ≤ ‖T‖ * ‖u‖ * ‖v‖ * ‖w‖ :=
  ((T u).le_opNorm₂ v w).trans (by gcongr; exact T.le_opNorm u)

end three

end general

end MathlibExt.KhesinClosed
