import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface.BringKummerTrivialIff

/-!
# `CechGenus4Good`, step 1 of 3: `nval_map`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Good` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nval_map
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

/-- Pushing a cochain forward changes its nerve values by the homomorphism. -/
theorem nval_map {X : Type} [TopologicalSpace X] {G H : Type} [TopologicalSpace G] [CommGroup G]
    [IsTopologicalGroup G] [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H]
    {ι : Type} {U : ι → Opens X} (φ : G →* H) (hφ : Continuous φ)
    (c : TwoCocycle U (contPresheaf X G)) (i j k : ι) :
    nval (c.map (postcomp X φ hφ)).toTwoCochain i j k = φ (nval c.toTwoCochain i j k) := by
  unfold nval
  split_ifs
  · rfl
  · exact (map_one φ).symm

end CentralExtension.Cech
