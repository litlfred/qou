import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Core.Cech.SimplexPieces
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalPull
import Mathlib.Analysis.Convex.PathConnected

/-!
# Realised simplicial complexes and their linear pieces (route R3, step S3a)

A finite simplicial complex with vertex type `V` and faces `F : Finset (Finset V)`
is realised as `PSpace F`: barycentric points of `ℝ^V` (nonnegative, summing to
`1`) whose support lies in one face. The vertex type is any finite type, so that the vertex set can
grow under subdivision; `Genus4.Space` is the case of vertices `Fin N`.

A **linear piece** `piece F S L` is the set of points whose `S`-coordinates are
positive and on which every linear form `ℓ ∈ L` (a coefficient vector) is
positive. It is **admissible** if every form has nonpositive coefficients
outside `S`. Open stars and their intersections are the pieces with `L = ∅`.

The realisation, the pieces, their star-convexity and the nerve statement are proved over any
ordered commutative ring in `QOU.Core.Cech.SimplexPieces`. This file and its chain add the topology
over `ℝ`.

## Results, all sorry-free

* `piece_starConvex`, `piece_isPreconnected`: an admissible piece is star-convex
  about the renormalised restriction of any of its points to `S`, hence
  preconnected. (Restricting to `S` can only raise an admissible form.)
* `piece_inter`, `Admissible.union`: pieces are closed under intersection.
* `inter_nonempty_iff`: the stars of a nonempty vertex set `S` meet iff `S` lies
  in a face (the nerve of the star cover is the complex).
* `star`, `connFamily_star`, `stars_cover`: the open-star cover is a
  `ConnFamily` covering the space.

## What this does NOT do

It does not subdivide (`CechEdgeSubdiv`), compare covers, or say anything about a
particular surface; the identification of the genus-4 model with Bring's curve
is a citation, and `hχ` (Poincaré–Hopf) stays a hypothesis downstream.
Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S3/S4

Archimedean step: T3 `mem_star`. The remaining 2 statement(s) of this file are one per module in the `CechPLComplex/` chain; import `QOU.Transcendental.BraidKnotOctonion.CechPLComplex.ConnFamilyStar` for all of them.
-/
open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

/-- The realised complex. -/
abbrev PSpace := {p : V → ℝ // p ∈ Real4 F}

theorem pieceA_isPreconnected {S : Finset V} {L : Set (V → ℝ)} (hS : S.Nonempty)
    (hL : Admissible S L) : IsPreconnected (pieceA F S L) := by
  rcases (pieceA F S L).eq_empty_or_nonempty with h | ⟨p, hp⟩
  · rw [h]; exact isPreconnected_empty
  · have hs : 0 < ∑ u ∈ S, p u := Finset.sum_pos (fun u hu => hp.2.1 u hu) hS
    have hm := proj_mem F hL hp (inv_pos.2 hs) (mul_inv_cancel₀ hs.ne')
    exact ((piece_starConvex F hm fun w h => proj_pos_mem h).isPathConnected
      hm).isConnected.isPreconnected

/-- **Admissible pieces are preconnected.** -/
theorem piece_isPreconnected {S : Finset V} {L : Set (V → ℝ)} (hS : S.Nonempty)
    (hL : Admissible S L) : IsPreconnected (piece F S L) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, piece_image]
  exact pieceA_isPreconnected F hS hL

/-! ### Stars -/

/-- The uniform weight on `S`: the `K = ℝ` instance of `QOU.Core.PL.unifW`. Its algebraic
properties (`unifW_sum`, `unifW_pos`, `unifW_nonneg`, `unifW_pos_mem`, `unifW_le_one`) are in
`QOU.Core.PL.UniformBarycenter`. -/
noncomputable abbrev unif (S : Finset V) : V → ℝ := QOU.Core.PL.unifW S

/-- The open star of a vertex. -/
def star (v : V) : Opens (PSpace F) :=
  ⟨{x | 0 < x.1 v}, isOpen_lt continuous_const ((continuous_apply v).comp continuous_subtype_val)⟩

theorem mem_star {v : V} {x : PSpace F} : x ∈ star F v ↔ 0 < x.1 v := Iff.rfl

theorem star_inter2 (i j : V) :
    ((star F i ⊓ star F j : Opens (PSpace F)) : Set (PSpace F)) = piece F {i, j} ∅ := by
  ext x; simp [star, piece]

theorem star_inter3 (i j k : V) :
    ((star F i ⊓ star F j ⊓ star F k : Opens (PSpace F)) : Set (PSpace F)) =
      piece F {i, j, k} ∅ := by
  ext x; simp [star, piece, and_assoc]

theorem star_inter4 (i j k l : V) :
    ((star F i ⊓ star F j ⊓ star F k ⊓ star F l : Opens (PSpace F)) : Set (PSpace F)) =
      piece F {i, j, k, l} ∅ := by
  ext x; simp [star, piece, and_assoc]

end CentralExtension.Cech.PL
