import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:wedderburn-mass-formula",
  uses: [
    "meqou-foundations:prop:hecke-three-strand-wedderburn",
    "def:transfer-matrix-operator",
  ],
  cites: ["geckpfeiffer2000"],
  authorNotes: [
    { kind: "status", date: "2026-12-10", body: "Neutral statement (owner cards 2026-12-10: \"Split the mass formulas\"; \"fix so it is correctlt stated/proved\"). Items 1-3 (multiplicative transfer matrix, eigenvalues = the two extremal characters, Markov readout), the log readouts of Phi_1, Phi_2, Phi_3, the weight relation 2 beta_3 + beta_2 + 6 = 0 and the n >= 4 partition facts are formalised ring-first in the sibling (headline three_invariant_readouts; phi1_eq, phi2_eq, phi2_add_phi3, weights_relation, extra_partitions_of_four_le). Cited, not formalised: the n = 3 block list (prop:three-parameters-wedderburn) and the block-partition correspondence at generic q (Geck-Pfeiffer Ch. 7-8). The weights are the choice (W). The atomic reading is rem:wedderburn-functional-atomic-reading." },
  ],
  title: "Three-invariant Wedderburn functional of a transfer chain",
  lean: { ref: "qou:QOU.WedderburnMass.Crossing.three_invariant_readouts",
    validation: "not_checked",
  },
});
