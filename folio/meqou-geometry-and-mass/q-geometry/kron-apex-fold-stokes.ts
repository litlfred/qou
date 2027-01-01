import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kron-apex-fold-stokes",
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
  title: "Kron apex folding of a tetrahedron: kite telescoping and the apex Stokes bound",
  uses: [
    "meqou-foundations:def:electrical-network",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kennelly-stellar-exact"
  ],
  cites: [
    "kennelly1899",
    "curtis-ingerman-morrow1998"
  ],
  proofs: [
    "prf:kron-apex-fold-stokes"
  ],
  tags: [
    "electrical-network",
    "topological-folding",
    "non-abelian-stokes",
    "kron-reduction"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 2 of `prop:high-energy-impact-folding-rebound` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is the Lean bundle `high_energy_impact_folding_rebound`; conjuncts 1, 12, 13 and 14 carry this item. A separate projection theorem was not added: restating these conjuncts would repeat `Matrix` in a new signature, which the matrix-use strangler forbids."
    }
  ],
});
