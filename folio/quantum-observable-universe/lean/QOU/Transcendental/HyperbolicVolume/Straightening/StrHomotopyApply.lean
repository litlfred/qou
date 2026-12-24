import QOU.Transcendental.HyperbolicVolume.Straightening.ContinuousGeodPt

set_option autoImplicit false

/-!
# Straightening of singular simplices: `strHomotopy_apply`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `strHomotopy_apply`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Homotopy
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **(4) The geodesic homotopy** from `σ` to `str σ`: at time `s` the point `σ f` moves a
fraction `s` of the way (in the hyperboloid sense) along the geodesic to `str σ f`. -/
noncomputable def strHomotopy (σ : C(Bary ι, H3)) : ContinuousMap.Homotopy σ (str σ) where
  toFun x := geodPt (σ x.2) (str σ x.2) x.1
  continuous_toFun := continuous_geodPt (σ.continuous.comp continuous_snd)
    ((str σ).continuous.comp continuous_snd) continuous_fst
  map_zero_left f := geodPt_zero _ _
  map_one_left f := geodPt_one _ _

theorem strHomotopy_apply (σ : C(Bary ι, H3)) (s : unitInterval) (f : Bary ι) :
    strHomotopy σ (s, f) = geodPt (σ f) (str σ f) s := rfl

end Homotopy
end QOU.HyperbolicVolume
