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
namespace CentralExtension.Cech.TriSurface
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)
/-! ### The degree of a cochain on the star cover -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G] [NeZero nF] [S.Valid]

theorem vals_cocycle (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    IsCocycle S.Q (S.vals c.toTwoCochain) := fun i j k l hq => by
  have e := congrArg Additive.ofMul
    (nval_cocycle S.connFamily_star c i j k l ((S.star4_nonempty_iff i j k l).mpr hq))
  simpa only [vals, ofMul_mul] using e

end CentralExtension.Cech.TriSurface
