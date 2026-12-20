import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSRel
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 2 of 9: `degS_one`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degS_one
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

/-- The degree on `H²` of the star cover. -/
noncomputable def degH2 : H2 U4 (contPresheaf Surf G) → G :=
  Quot.lift (fun c => degS c.toTwoCochain) (fun _ _ h => (degS_rel h).symm)

omit [DiscreteTopology G] in
theorem degS_one : degS (TwoCocycle.one : TwoCocycle U4 (contPresheaf Surf G)).toTwoCochain = 1 := by
  have h0 : vals (TwoCocycle.one : TwoCocycle U4 (contPresheaf Surf G)).toTwoCochain =
      fun _ _ _ => 0 := by
    funext i j k
    simp only [vals]
    unfold nval; split_ifs <;> rfl
  rw [degS, h0]
  have : deg (fun _ _ _ => (0 : Additive G)) = 0 := by simp [deg, V2_zero]
  rw [this]; rfl
end CentralExtension.Cech.Genus4
