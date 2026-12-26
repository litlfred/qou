import QOU.Transcendental.HyperbolicVolume.Straightening.StrCompPushB

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- **(3) Equivariance**: `str (g ∘ σ) = g ∘ str σ`. -/
theorem str_smulH (g : SL2) (σ : C(Bary ι, H3)) :
    str ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ)
      = (⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp (str σ) := by
  ext1 f
  have : comb (verts ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ)) f
      = hermAct (ent g) (comb (verts σ) f) := by
    simp only [comb, verts, ContinuousMap.comp_apply, ContinuousMap.coe_mk, hyp_smulH]
    rw [hermAct_finset_sum]; simp only [hermAct_smul]
  rw [ContinuousMap.comp_apply, str_apply, str_apply, ContinuousMap.coe_mk, straight,
    straight, smulH_rayPt]
  exact rayPt_congr this _ _ _ _

end Straight
end QOU.HyperbolicVolume
