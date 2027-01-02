import { proof } from "../../schema/builders";

export default proof({
  label: "prf:whitehead-lemmas",
  lean: { ref: "qou:LieCohomology.whitehead_lemmas" },
  title: "Proof of the Casimir homotopy, Whitehead's lemmas and Weyl's theorem",
  uses: ["thm:whitehead-lemmas"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Follows the Lean step by step: `sum_commutator` (the induction in item 1), `isInvariantPair_of_dual` and `eq_bot_of_traceForm_eq_zero` (item 2, with Cartan's criterion from `MathlibExt.CartanCriterion`), `Exact.of_submodule`, `exact_of_trivial`, `exact_zero_of_isTrivial`, `exact_one_of_isTrivial`, `exists_values` (item 3). The closing example over the integers is not in Lean." },
  ],
});
