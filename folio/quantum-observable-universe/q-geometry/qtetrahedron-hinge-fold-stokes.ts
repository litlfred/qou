import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qtetrahedron-hinge-fold-stokes",
  lean: {
    "ref": "qou:QOU.QuantumNetworks.qtetrahedron_hinge_fold_stokes_statement"
  },
  title: "Hinge folding of a $q$-tetrahedron onto one facet: Yekutieli Stokes relation and folding cost",
  uses: [
    "def:electrical-network"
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
      "body": "Item 1 of `prop:high-energy-impact-folding-rebound` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is `qtetrahedron_hinge_fold_stokes_statement`, a projection of the Lean bundle `high_energy_impact_folding_rebound` onto the conjuncts of this item (stated over `Type`)."
    }
  ],
});
