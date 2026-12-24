import QOU.Transcendental.Observations.SpectralMeasure
import Mathlib.MeasureTheory.Function.L1Space.Integrable

/-!
# FormResolution: `green_inner`

One archimedean statement of `QOU.Transcendental.Observations.FormResolution`.

Archimedean step: T3 green_inner
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.FormResolution

open MeasureTheory Filter Topology Set InnerProductSpace
open QOU.Transcendental.Observations.SpectralMeasure

variable {V W : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [NormedAddCommGroup W] [InnerProductSpace ℂ W] [CompleteSpace W]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `K = j* j`, the weak inverse of `H + c`. -/
noncomputable def green (j : V →L[ℂ] W) : V →L[ℂ] V := (ContinuousLinearMap.adjoint j).comp j

variable (j : V →L[ℂ] W)

theorem green_inner (u v : V) : ⟪u, green j v⟫ = ⟪j u, j v⟫ := by
  simp [green, ContinuousLinearMap.adjoint_inner_right]

end QOU.Transcendental.Observations.FormResolution
