import { proof } from "../../schema/builders";

export default proof({
  label: "prf:canonical-nuclear-word-components",
  title: "Proof that every branch closure of the canonical nuclear word has $A+1$ components",
  uses: ["prop:canonical-nuclear-word-components", "def:canonical-braid-interface-composition"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The Lean proves this for every $A$. It builds the signed word from the block and interface data and shows its generators are those above (`signedWord_gens`). It computes the permutation in closed form by the induction just described (`run_wordGens`), proves that two strands share a cycle exactly when they share the index (`sameOrbit_iff`, and for the signed word of any flavour sequence `signedWord_sameOrbit_iff`), and counts the cycles: the quotient of the $3A$ strands by \"same cycle\" has $A + 1$ elements (`orbit_count`).\"" },
  ],
});
