import QOU.Transcendental.BraidKnotOctonion.CechSphereGood.NormLeSumAbs
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap

/-!
# The hemisphere cover computes `Ȟ²(S²)` (step C2)

Step P4 of the C2 comparison (route R3, surface case). A box of hemisphere
coordinates with both sides at most `η` has diameter less than `24 η` on the
sphere. By the Lebesgue number lemma, the fine reached box families of
`exists_fine` refine any open cover of `S²`, so every open cover has a good
refinement relative to the hemisphere cover, and `hemiComputesCech_of_good`
gives the instance `HemiComputesCech G` for every discrete commutative
topological group `G`.

This makes `sphereEquiv`, `sphereEquiv_eq_one_iff` and `sphereEquiv_map`, and
the sphere Kummer data built on them, unconditional.

## Results, all sorry-free

* `dist_lt_of_mem_box`: the diameter bound.
* `hasGoodRefinement_sphere`: every open cover of `S²` has a good refinement.
* `instance : HemiComputesCech G`.
* `kummerSurfaceData_sphere'`: `KummerSurfaceData` on `S²` over all open covers,
  with no hypothesis.

-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2
Bean `qou-skn4`.

This file is split into a chain under `CechSphereGood/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech

local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

/-! ### Diameter of a small box -/

theorem tsgn_sq (i : Fin 4) (k : Fin 3) : tsgn i k ^ 2 = 1 := by
  fin_cases i <;> fin_cases k <;> simp [tsgn]

theorem abs_tsgn (i : Fin 4) (k : Fin 3) : |tsgn i k| = 1 := by
  rcases sq_eq_one_iff.1 (tsgn_sq i k) with h | h <;> simp [h]
end CentralExtension.Cech
