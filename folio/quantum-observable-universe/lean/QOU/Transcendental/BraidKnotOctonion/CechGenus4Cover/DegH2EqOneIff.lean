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
namespace CentralExtension.Cech.TriSurface
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)
/-! ### The degree of a cochain on the star cover -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G] [NeZero nF] [S.Valid]

/-- **`H²` of the star cover is `G`.** -/
noncomputable def h2Equiv : H2 S.openStar (contPresheaf S.Surf G) ≃ G :=
  Equiv.ofBijective S.degH2 ⟨S.degH2_injective, S.degH2_surjective⟩



/-- **The degree detects the trivial class.** -/
theorem degH2_eq_one_iff (c : TwoCocycle S.openStar (contPresheaf S.Surf G)) :
    S.degS c.toTwoCochain = 1 ↔ TwoCocycle.Rel TwoCocycle.one c := by
  constructor
  · intro h; exact S.rel_of_degS_eq _ _ (by rw [S.degS_one, h])
  · intro h; rw [S.degS_rel h, S.degS_one]

end CentralExtension.Cech.TriSurface
