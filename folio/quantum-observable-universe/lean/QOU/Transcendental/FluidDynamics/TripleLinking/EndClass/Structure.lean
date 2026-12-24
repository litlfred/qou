import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUi
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.HasDegsUmap

/-!
# The end of a lift determines the degrees of the loop: structure

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The constant path `exp (2π (b·x) i)`. -/
noncomputable def expPath (b : Fin 3 → ℤ) : pathGroup fun _ => ui :=
  commPath (uMap_expMap b hasDegs_ui.umap.1 hasDegs_ui.umap.2.1 hasDegs_ui.umap.2.2) fun _ => circ_comm _ _ _

end QOU.TripleLinking
