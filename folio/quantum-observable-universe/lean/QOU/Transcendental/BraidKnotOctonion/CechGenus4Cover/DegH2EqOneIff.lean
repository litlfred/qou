import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSRel
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSOne
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegH2Surjective
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 9 of 9: `degH2_eq_one_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_eq_one_iff
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

/-- **`H²` of the star cover is `G`.** -/
noncomputable def h2Equiv : H2 U4 (contPresheaf Surf G) ≃ G :=
  Equiv.ofBijective degH2 ⟨degH2_injective, degH2_surjective⟩

/-- **The degree detects the trivial class.** -/
theorem degH2_eq_one_iff (c : TwoCocycle U4 (contPresheaf Surf G)) :
    degS c.toTwoCochain = 1 ↔ TwoCocycle.Rel TwoCocycle.one c := by
  constructor
  · intro h; exact rel_of_degS_eq _ _ (by rw [degS_one, h])
  · intro h; rw [degS_rel h, degS_one]

end CentralExtension.Cech.Genus4
