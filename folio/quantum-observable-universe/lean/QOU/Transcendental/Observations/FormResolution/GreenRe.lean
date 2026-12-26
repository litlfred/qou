import QOU.Transcendental.Observations.FormResolution.GreenSelfAdjoint

/-!
# FormResolution: `green_re`

One archimedean statement of `QOU.Transcendental.Observations.FormResolution`.

Archimedean step: T3 green_re
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.FormResolution

open MeasureTheory Filter Topology Set InnerProductSpace
open QOU.Transcendental.Observations.SpectralMeasure

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (j : V →L[ℂ] W)

theorem green_re (v : V) : (⟪v, green j v⟫).re = ‖j v‖ ^ 2 := by
  rw [green_inner, ← inner_self_eq_norm_sq (𝕜 := ℂ)]; rfl

end QOU.Transcendental.Observations.FormResolution
