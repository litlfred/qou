import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.ConjLoopStdPath
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.DegreeCommConst
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUi
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `degree_stdPath_expPath`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `degree_stdPath_expPath`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

lemma degree_stdPath_expPath {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {j : Fin 3} {q : Fin 3 → ℤ} (hs : SphMap (stdMap j) q) (b : Fin 3 → ℤ) :
    D (closeUp ⁅stdUPath j, expPath b⁆.1) = 2 * ∑ i, b i * q i := by
  have hW' : HasDegs (conjLoop (stdUPath j).1 fun _ => ui) q := by rw [conjLoop_stdPath]; exact hs.hasDegs
  exact (degree_comm_const hD hasDegs_ui hW' b).trans (by simp)

end QOU.TripleLinking
