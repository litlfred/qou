import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good.NvalMap
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import QOU.Transcendental.BraidKnotOctonion.CechKummerSurface

/-!
# `CechGenus4Good`, step 2 of 3: `single_sub_sq_le`

Split from `QOU.Transcendental.BraidKnotOctonion.CechGenus4Good` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 single_sub_sq_le
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

namespace Genus4

/-! ### `Surf` as a linear triangulation of itself -/

/-- The faces of the genus-4 triangulation, as a finset of faces. -/
def F0 : Finset (Finset (Fin 19)) := Finset.univ.image face4

theorem single_sub_sq_le (x y i : Fin 19) :
    ((Pi.single x 1 : Fin 19 → ℝ) i - (Pi.single y 1 : Fin 19 → ℝ) i) ^ 2 ≤
      (Pi.single x 1 : Fin 19 → ℝ) i + (Pi.single y 1 : Fin 19 → ℝ) i := by
  by_cases hx : i = x <;> by_cases hy : i = y
  · subst hx; subst hy; simp
  · subst hx; simp [hy]
  · subst hy; simp [hx]
  · simp [hx, hy]
end Genus4
end CentralExtension.Cech
