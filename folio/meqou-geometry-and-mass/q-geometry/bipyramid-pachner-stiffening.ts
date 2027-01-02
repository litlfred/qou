import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bipyramid-pachner-stiffening",
  lean: { ref: "qou:QOU.QuantumNetworks.bipyramid_pachner_stiffening_statement" },
  title: "Kite tails, the amphichiral bipyramid, and Pachner $2 \\to 3$ axial stiffening",
  uses: [
    "meqou-foundations:def:electrical-network",
    "prop:kron-apex-fold-stokes"
  ],
  proofs: [
    "prf:bipyramid-pachner-stiffening"
  ],
  tags: [
    "electrical-network",
    "topological-folding",
    "non-abelian-stokes",
    "pachner-move",
    "q-tetrahedron"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 5 of `prop:high-energy-impact-folding-rebound` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is `bipyramid_pachner_stiffening_statement`, a projection of the Lean bundle `high_energy_impact_folding_rebound` onto the conjuncts of this item (stated over `Type`)."
    }
  ],
});
