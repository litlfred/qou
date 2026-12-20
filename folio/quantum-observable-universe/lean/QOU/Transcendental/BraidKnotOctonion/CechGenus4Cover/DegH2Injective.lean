import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSOne
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.RelOfDegSEq
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `CechGenus4Cover`, step 6 of 9: `degH2_injective`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_injective
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

theorem degH2_injective : Function.Injective (degH2 (G := G)) := by
  intro x y h
  induction x using Quot.ind with
  | mk c₁ =>
    induction y using Quot.ind with
    | mk c₂ => exact Quot.sound (rel_of_degS_eq c₁ c₂ h)
end CentralExtension.Cech.Genus4
