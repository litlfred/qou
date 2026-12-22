import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-markov-weights-unique",
  title: "Proof that the Jones--Markov weights are unique",
  uses: ["prop:jones-markov-weights-unique", "prop:hoefsmit-seminormal-form"],
  cites: ["geckpfeiffer2000", "ram1991", "hoefsmit1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The tables are data: the Lean checks the identities below for them, not that they are the characters. | The Lean checks the case $n = 3$ by its determinant and the cases $n = 4, 5$ by the identities above. For general $n$ this step is cited, not formalised." },
  ],
});
