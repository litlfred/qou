import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ThreeSubLe

/-!
# Uniform bounds for the solutions of the geodesic equation: `GeoE.neg`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 GeoE.neg
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

section three

/-- The geodesic equation, on any space. -/
def GeoE (g : E → E →L[ℝ] E →L[ℝ] ℝ) (x p a : E) : Prop :=
  ∀ z, g x a z = (1 / 2) * fderiv ℝ g x z p p - fderiv ℝ g x p p z

omit [FiniteDimensional ℝ E] in
lemma GeoE.neg {g : E → E →L[ℝ] E →L[ℝ] ℝ} {x p a : E} (h : GeoE g x p a) {ε : ℝ}
    (hε : ε = 1 ∨ ε = -1) : GeoE g x (ε • p) a := fun z => by
  rw [h z]; rcases hε with rfl | rfl <;> simp

end three

end general

end MathlibExt.KhesinClosed
