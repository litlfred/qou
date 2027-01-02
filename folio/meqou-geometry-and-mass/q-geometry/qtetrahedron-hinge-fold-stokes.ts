import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qtetrahedron-hinge-fold-stokes",
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
  title: "Hinge folding of a $q$-tetrahedron onto one facet: Yekutieli Stokes relation and folding cost",
  uses: [
    "meqou-foundations:def:electrical-network"
  ],
  proofs: [
    "prf:qtetrahedron-hinge-fold-stokes"
  ],
  tags: [
    "electrical-network",
    "topological-folding",
    "non-abelian-stokes",
    "q-tetrahedron"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 1 of `prop:high-energy-impact-folding-rebound` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is the Lean bundle `high_energy_impact_folding_rebound`; conjuncts 0, 3, 7, 10, 11 and 22 carry this item. A separate projection theorem was not added: restating these conjuncts would repeat `Matrix` in a new signature, which the matrix-use strangler forbids."
    }
  ],
});
