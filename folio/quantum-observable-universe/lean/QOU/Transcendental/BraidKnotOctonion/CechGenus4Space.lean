import QOU.Core.Cech.TriSurface
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalPull
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.StarsCover

/-!
# A triangulated surface as a space, and its open-star cover (route R3, step S2a)

`Space face` is the geometric realisation of a finite simplicial 2-complex with
vertices `Fin N` and faces `face : Fin m → Finset (Fin N)`: barycentric points of
`ℝ^N` (nonnegative, summing to `1`) whose support lies in one face. The open
star of a vertex `v` is the set where the `v`-coordinate is positive.

## Results, all sorry-free

* `Space face` is the space `PL.PSpace` of the finite set of faces, and `star` is its open star.
  So the nerve statement, star-convexity and the cover come from `QOU.Core.Cech.SimplexPieces` and
  `CechPLComplex`; they are not proved again here.
* `stars_isPreconnected`: every intersection of stars is preconnected.
* For any triangulated surface `S : TriSurface` (faces `{fA f, fB f, fC f}`), on its
  realisation `S.Surf` with star cover `S.openStar`: `connFamily_star` (a `ConnFamily`) and
  `star3_nonempty_iff` (a triple of stars meets iff the three vertices lie in
  one face).

## What this does NOT do

It does not identify this space with Bring's curve (that is the classification
of closed surfaces, a citation), and it does not compute the colimit `Ȟ²` over
all covers (steps S3–S4). Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S2
-/
open Topology

namespace CentralExtension.Cech.Genus4

section Realize


variable {N m : ℕ} (face : Fin m → Finset (Fin N))

/-- The realisation of the complex with faces `face f` inside the standard simplex of `ℝ^N`. -/
abbrev Real4 : Set (Fin N → ℝ) := PL.Real4 (Finset.univ.image face)

/-- The realised complex with faces `face f`: the space `PL.PSpace` of the finite set of faces. -/
abbrev Space := PL.PSpace (Finset.univ.image face)

/-- The open star of a vertex. -/
abbrev star (v : Fin N) : TopologicalSpace.Opens (Space face) :=
  PL.star (Finset.univ.image face) v

/-- The points where every vertex of `S` has positive coordinate form the piece `(S, ∅)`. -/
theorem star_set_eq (S : Finset (Fin N)) :
    {x : Space face | ∀ v ∈ S, 0 < x.1 v} = PL.piece (Finset.univ.image face) S ∅ := by
  ext x; simp [PL.piece]

theorem stars_isPreconnected (S : Finset (Fin N)) (hS : S.Nonempty) :
    IsPreconnected {x : Space face | ∀ v ∈ S, 0 < x.1 v} := by
  rw [star_set_eq]
  exact PL.piece_isPreconnected _ hS (PL.admissible_empty S)

end Realize

end CentralExtension.Cech.Genus4

/-! ### The realisation of a triangulated surface -/

namespace CentralExtension.Cech.TriSurface

open Genus4 (Space star star_set_eq stars_isPreconnected)

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF)

/-- The realised surface of `S`. -/
abbrev Surf := Space S.face

/-- The open-star cover, one open set per vertex. -/
def openStar : Fin nV → TopologicalSpace.Opens S.Surf := star S.face

theorem U_inter3 (i j k : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k : TopologicalSpace.Opens S.Surf) : Set S.Surf) =
      {x : S.Surf | ∀ v ∈ ({i, j, k} : Finset (Fin nV)), 0 < x.1 v} := by
  ext x; simp [TriSurface.openStar, PL.star, and_assoc]

theorem U_inter2 (i j : Fin nV) :
    ((S.openStar i ⊓ S.openStar j : TopologicalSpace.Opens S.Surf) : Set S.Surf) =
      {x : S.Surf | ∀ v ∈ ({i, j} : Finset (Fin nV)), 0 < x.1 v} := by
  ext x; simp [TriSurface.openStar, PL.star]

theorem connFamily_star : ConnFamily S.openStar where
  pre3 i j k := by
    rw [U_inter3]; exact stars_isPreconnected S.face _ (by simp)
  pre2 i j := by
    rw [U_inter2]; exact stars_isPreconnected S.face _ (by simp)

theorem U_covers (x : S.Surf) : ∃ v, x ∈ S.openStar v :=
  PL.stars_cover _ x

/-- **Nerve.** Three stars meet iff the three vertices lie in one face. -/
theorem star3_nonempty_iff (i j k : Fin nV) :
    ((S.openStar i ⊓ S.openStar j ⊓ S.openStar k : TopologicalSpace.Opens S.Surf) : Set S.Surf).Nonempty ↔
      ∃ f, ({i, j, k} : Finset (Fin nV)) ⊆ S.face f := by
  rw [U_inter3, star_set_eq, PL.inter_nonempty_iff _ (by simp)]
  simp

end CentralExtension.Cech.TriSurface
