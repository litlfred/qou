import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-pair-word-reduces-to-four-crossings",
  title: "The five-vertex word of a lepton pair is a braid with four crossings",
  lean: { ref: "qou:QOU.QBeta.GammaGammaPairReduction.cancellation_count" },
  proofs: ["prf:lepton-pair-word-reduces-to-four-crossings"],
  uses: ["prop:photon-vertex-class"],
  tags: ["braid-group", "photon-vertex", "lepton-pair", "word-reduction"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-v1a8, photon-vertex words cluster). Lean, sorry-free, in `GammaGammaPairReduction` (braid words with letters on any number of strands, numbered from 0): `cancellation_count` bundles `pairWord_braidEq_reduced`, `four_le_length` and the count (10 - 4)/2 = 3; `pairWord'_braidEq` is the second word, `length_even` the parity, `eval_pairWord` the equality of the values of the first word in every group with elements that satisfy the braid relations (the second follows from `eval_braidEq`). Part (c) is on paper only." },
  ],
});
