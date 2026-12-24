/-
QOU.Mass.CoordinationBinding: the per-nucleon coordination number z(A) = A − 1 and the bond
count C(A,2) of the complete graph on `A` nucleons, as thin wrappers over Mathlib `SimpleGraph`
facts, with the handshake identity that links them.

The extensive law `B = ε · C(A,2)` is not stated here. It is excluded:
`QOU.Mass.CoordinationSaturation.complete_graph_no_saturation` shows that it makes `B(A)/A`
unbounded in `A`. The conditional structure that carried it was retired to
fsh-guts/retired-lean/bond-extensive-binding-2026-12-23/ (owner card 2026-12-23).

The graph facts are used by `QOU.MassTheory.BraidPathNotCoordination`. All values are in `ℕ`.
-/
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Combinatorics.SimpleGraph.DegreeSum

namespace QOU.Mass.CoordinationBinding

open Finset SimpleGraph

variable {A : ℕ}

/-- **Per-nucleon coordination number `z(A) = A − 1`.** In the fully-coordinated cluster of
`A` nucleons — the complete graph `⊤ : SimpleGraph (Fin A)` — every nucleon is bonded to the
other `A − 1`, i.e. its degree is `A − 1`. -/
theorem coordination_degree (v : Fin A) : (⊤ : SimpleGraph (Fin A)).degree v = A - 1 := by
  simp [Fintype.card_fin]

/-- **Total nucleon–nucleon bond count `C(A,2)`.** The number of edges of the
fully-coordinated cluster on `A` nucleons is `A.choose 2`. -/
theorem bond_count :
    (⊤ : SimpleGraph (Fin A)).edgeFinset.card = A.choose 2 := by
  rw [SimpleGraph.card_edgeFinset_top_eq_card_choose_two, Fintype.card_fin]

/-- **Handshake identity.** Summing the per-nucleon coordination degree over all `A` nucleons
double-counts every bond: `∑_v deg v = 2 · C(A,2)`. Ties the two counts above together. -/
theorem coordination_handshake :
    ∑ v : Fin A, (⊤ : SimpleGraph (Fin A)).degree v = 2 * A.choose 2 := by
  rw [SimpleGraph.sum_degrees_eq_twice_card_edges, bond_count]

end QOU.Mass.CoordinationBinding
