import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSOne
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `H²` of the open-star cover of a triangulated surface (route R3, step S2b)

Let `S.openStar` be the open-star cover of the realised surface `S.Surf` of a valid
`S : TriSurface` (`CechGenus4Space`), and `G` a discrete commutative topological group. A
2-cochain is a function on ordered triples of vertices (`nval`,
`CechNerveValues`), and its degree `degS` is the combinatorial degree
`TriSurface.deg`.

## Results, all sorry-free

* `rel_of_degS_eq`, `degH2_injective`: equal degrees force cohomologous cocycles.
* `degS_ofNval`, `degH2_surjective`: every `g : G` is a degree.
* `h2Equiv`: hence `H²(S.openStar, G) ≃ G`.
* `degH2_eq_one_iff`: the degree detects the trivial class.

## What this does NOT do

This is `H²` of ONE cover. It does not compare with the colimit `Ȟ²` over all
open covers (steps S3–S4), and it does not identify `S.Surf` with Bring's curve.
Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S2

The linear algebra of the degree (`deg_sub`, `V2_map`, `deg_map`) now lives in
`QOU.Core.Cech.Genus4DegreeLinear` (same names; strangler bean `qou-tnz4`).
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.TriSurface
open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)
local notation "NC" => NerveNormalize.cob
variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)

theorem U_inter4 (i j k l : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k ⊓ S.openStar l : Opens S.Surf) : Set S.Surf) =
      {x : S.Surf | ∀ v ∈ ({i, j, k, l} : Finset (Fin nV)), 0 < x.1 v} := by
  ext x; simp [TriSurface.openStar, Genus4.star, and_assoc]



/-- Four stars meet iff the four vertices lie in one face. -/
theorem star4_nonempty_iff (i j k l : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k ⊓ S.openStar l : Opens S.Surf) : Set S.Surf).Nonempty ↔ S.Q {i, j, k, l} := by
  show _ ↔ ∃ f, ({i, j, k, l} : Finset (Fin nV)) ⊆ S.face f
  rw [U_inter4, ← Genus4.inter_nonempty_iff S.face (by simp : ({i, j, k, l} : Finset (Fin nV)).Nonempty),
    ← Genus4.star_set_eq, Set.image_nonempty]

end CentralExtension.Cech.TriSurface
