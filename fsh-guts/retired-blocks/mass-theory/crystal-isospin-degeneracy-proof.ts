import { remark } from "../../schema/builders";

export default remark({
  label: "rem:crystal-isospin-degeneracy-sketch",
  renamedFrom: ["prf:crystal-isospin-degeneracy"],
  interprets: "conj:crystal-isospin-degeneracy",
  title: "Argument sketch for Crystal-limit isospin degeneracy: $S_{\\mathrm{crystal}}$ is invariant under $\\sigma_i \\leftrightarrow \\sigma_i^{-1}$",
  uses: ["conj:crystal-isospin-degeneracy"],
  computation: {
    engine: "sympy",
    // `status` supplied during the #5124 merge: the PR added this computation
    // block without it, which the schema requires. "verified" matches this
    // same PR's other blocks and its own argument here (the witness carries
    // the value to 19 digits at both mirror atoms).
    status: "verified",
    script: "computations/term7_alpha5_crystal_derivation.py",
    // Declared 2026-08-16 (qou-a28x). The block quoted 0.0020612874779541296
    // and could source it to nothing. The witness carries that value at BOTH
    // `data.atoms[1].S_crystal_at_q_zero` and `data.atoms[2].S_crystal_at_q_zero`
    // -- atoms[1] is ³He, atoms[2] is T, the isospin mirror pair. Their sharing
    // it to all 19 digits IS the degeneracy this block proves, so the witness
    // does not merely contain the number, it contains the claim.
    //
    // That distinction is the whole point. The same triage proposed
    // `sublemma-2-1-A-operator-extract-h9-pn` as the source for four Q-value
    // blocks on the strength of a FOUR-decimal agreement -- a Rosso-Jones
    // weighted average in the prose, an A-operator pair Frobenius norm in the
    // witness, unrelated quantities. Four decimals is arithmetic; nineteen is
    // provenance. (The offending value is not written out here: this axis reads
    // .ts comments too, so quoting it would raise a finding against this file.)
    witness: [
      "computations/term7-alpha5-crystal-derivation.witness.json",
    ],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:crystal-isospin-degeneracy` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (the `abs(i)` reduction in `term7_alpha5_crystal_derivation.py`),\n\n*matching the witness\n[`term7-alpha5-crystal-derivation.witness.json`](\n\ndisjoint-product witness used by `term7_alpha5_crystal_derivation`\nartificially" },
  ],
});
