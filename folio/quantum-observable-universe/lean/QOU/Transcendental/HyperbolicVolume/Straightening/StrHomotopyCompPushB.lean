import QOU.Transcendental.HyperbolicVolume.Straightening.StrHomotopyVertex

set_option autoImplicit false

/-!
# Straightening of singular simplices: `strHomotopy_comp_pushB`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `strHomotopy_comp_pushB`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Homotopy
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The homotopy is natural in the simplicial operator `θ`. -/
theorem strHomotopy_comp_pushB {κ : Type*} [Fintype κ] [DecidableEq κ] (θ : ι → κ)
    (σ : C(Bary κ, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy (σ.comp ⟨pushB θ, continuous_pushB θ⟩) (s, f) = strHomotopy σ (s, pushB θ f) := by
  rw [strHomotopy_apply, strHomotopy_apply, str_comp_pushB]; rfl

end Homotopy
end QOU.HyperbolicVolume
