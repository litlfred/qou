import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSRel
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 4 of 9: `vals_cocycle`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 vals_cocycle
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

theorem vals_cocycle (c : TwoCocycle U4 (contPresheaf Surf G)) :
    IsCocycle Q4 (vals c.toTwoCochain) := fun i j k l hq => by
  have e := congrArg Additive.ofMul
    (nval_cocycle connFamily_star c i j k l ((star4_nonempty_iff i j k l).mpr hq))
  simpa only [vals, ofMul_mul] using e
end CentralExtension.Cech.Genus4
