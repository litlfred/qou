import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport
import QOU.Transcendental.MathlibExt.LocalCocycleTransport
import QOU.Transcendental.MathlibExt.LocalCocycleTransport.GaugeLocal

/-!
# `FlatCocycle`, step 1 of 6: `IsFlatOn.mono'`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatCocycle.lean`.

Archimedean step: T1 IsFlatOn.mono'
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace KZHolonomy

open Set Metric _root_.MathlibExt

variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem IsFlatOn.mono' {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D D' : Set E}
    (h : IsFlatOn ω ω' D) (hD : D' ⊆ D) : IsFlatOn ω ω' D' :=
  ⟨fun y hy => h.hasFDerivAt y (hD hy), h.continuousOn.mono hD, fun y hy => h.flat y (hD hy)⟩

end KZHolonomy
