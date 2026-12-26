import QOU.Transcendental.HyperbolicVolume.Straightening.StrHomotopyCompPushB

set_option autoImplicit false

/-!
# Straightening of singular simplices: `strHomotopy_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `strHomotopy_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Homotopy
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The homotopy is equivariant under the isometries. -/
theorem strHomotopy_smulH (g : SL2) (σ : C(Bary ι, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ) (s, f)
      = smulH g (strHomotopy σ (s, f)) := by
  rw [strHomotopy_apply, strHomotopy_apply, str_smulH]
  exact geodPt_smulH g _ _ s

end Homotopy
end QOU.HyperbolicVolume
