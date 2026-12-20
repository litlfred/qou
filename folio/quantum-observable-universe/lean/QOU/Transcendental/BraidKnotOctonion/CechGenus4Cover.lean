import QOU.Transcendental.BraidKnotOctonion.CechGenus4Cover.DegSOne
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Space
import QOU.Core.Cech.Genus4DegreeLinear

/-!
# `H²` of the open-star cover of the genus-4 surface (route R3, step S2b)

Let `U4` be the open-star cover of the realised genus-4 surface `Surf`
(`CechGenus4Space`), and `G` a discrete commutative topological group. A
2-cochain is a function on ordered triples of vertices (`nval`,
`CechNerveValues`), and its degree `degS` is the combinatorial degree of
`CechGenus4Degree`.

## Results, all sorry-free

* `rel_of_degS_eq`, `degH2_injective`: equal degrees force cohomologous cocycles.
* `degS_ofNval`, `degH2_surjective`: every `g : G` is a degree.
* `h2Equiv`: hence `H²(U4, G) ≃ G`.
* `degH2_eq_one_iff`: the degree detects the trivial class.
* `deg_map`: the combinatorial degree commutes with additive maps of
  coefficients (naturality on the cover is left for step S4).

## What this does NOT do

This is `H²` of ONE cover. It does not compare with the colimit `Ȟ²` over all
open covers (steps S3–S4), and it does not identify `Surf` with Bring's curve.
Bean `qou-skn4`.

-- Ref: [leitner2026] lifting-and-descent, route R3, surface step S2

The linear algebra of the degree (`deg_sub`, `V2_map`, `deg_map`) now lives in
`QOU.Core.Cech.Genus4DegreeLinear` (same names; strangler bean `qou-tnz4`).

This file is split into a chain under `CechGenus4Cover/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.Genus4

open CechGerbe
open NerveNormalize (IsCocycle V2 V1 w1 w2)

local notation "NC" => NerveNormalize.cob

theorem U4_inter4 (i j k l : Fin 19) :
    ((U4 i ⊓ U4 j ⊓ U4 k ⊓ U4 l : Opens Surf) : Set Surf) =
      {x : Surf | ∀ v ∈ ({i, j, k, l} : Finset (Fin 19)), 0 < x.1 v} := by
  ext x; simp [U4, star, and_assoc]

/-- Four stars meet iff the four vertices lie in one face. -/
theorem star4_nonempty_iff (i j k l : Fin 19) :
    ((U4 i ⊓ U4 j ⊓ U4 k ⊓ U4 l : Opens Surf) : Set Surf).Nonempty ↔ Q4 {i, j, k, l} := by
  show _ ↔ ∃ f, ({i, j, k, l} : Finset (Fin 19)) ⊆ face4 f
  rw [U4_inter4, ← inter_nonempty_iff face4 (by simp : ({i, j, k, l} : Finset (Fin 19)).Nonempty),
    ← star_set_eq, Set.image_nonempty]
end CentralExtension.Cech.Genus4
