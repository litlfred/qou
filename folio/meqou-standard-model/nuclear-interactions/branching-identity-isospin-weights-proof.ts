import { proof } from "../../schema/builders";

export default proof({
  label: "prf:branching-identity-isospin-weights",
  of: "prop:branching-identity-isospin-weights",
  title: "Proof of the branching identities for the isospin weights",
  uses: ["prop:branching-identity-isospin-weights", "meqou-geometry-and-mass:prop:markov-branching-three-term"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.branching_identity_isospin_weights_package" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Steps 2 and 3 are `mu_triplet_eq_branch` and `mu_singlet_eq_branch` in `QOU.QBeta.GramSignature`, each a single `linear_combination` with the coefficients used above. Step 5 is `antisym_weight_closed_form` (the elimination, done by one `linear_combination` after clearing denominators) and `antisym_weight_eq_zero_of_conventionD`. `branching_identity_isospin_weights_package` bundles the two identities and the convention-D clause in the form stated.\"" },
  ],
});
