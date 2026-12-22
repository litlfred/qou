import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phi-q-categorical-truncation-argument",
  interprets: "conj:phi-q-categorical-truncation",
  uses: [
    "conj:phi-q-categorical-truncation",
    // Items 1-4 carry the centre-projection half; item 5 shows the per-level
    // Phi_q identity cannot hold together with stabilisation.
    "prop:cell-depth-truncation",
    "prop:categorical-mass-markov",
    // Step 5 is conditional on this conjecture, named as such in the prose.
    "conj:quantum-dilogarithm-stratified",
  ],
  tags: [
    "brane-tower",
    "spectral-sequence",
    "centre-stratification",
  ],
});
