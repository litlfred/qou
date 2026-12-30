import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.CloseUpCommConst
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUi
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUmap
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.IsDegreeStar
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `degree_expPath`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `degree_expPath`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

lemma degree_expPath {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) (y : pathGroup fun _ => ui) (b : Fin 3 → ℤ)
    (hu : UMap (expMap b (conjLoop y.1 fun _ => ui))) : D (closeUp ⁅y, expPath b⁆.1) = D (expMap b (conjLoop y.1 fun _ => ui)) := by
  have uE := uMap_expMap b hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2
  have e := hD.mul hu uE.star
  rw [hD.star uE, hasDegs_ui.degree hD] at e
  refine (congrArg D (funext fun x => closeUp_comm_const hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2 y b x)).trans (e.trans (by simp))

end QOU.TripleLinking
