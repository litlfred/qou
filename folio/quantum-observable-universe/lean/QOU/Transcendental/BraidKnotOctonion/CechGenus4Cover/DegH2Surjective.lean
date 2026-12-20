import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSOne
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSGCocycle
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 8 of 9: `degH2_surjective`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_surjective
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

theorem degH2_surjective : Function.Surjective (degH2 (G := G)) :=
  fun g => ⟨Quot.mk _ (gCocycle g), degS_gCocycle g⟩
end CentralExtension.Cech.Genus4
