import { proof } from "../../schema/builders";

export default proof({
  label: "prf:light-nuclei-a2-bond-tail",
  title: "Proof of the light-nuclei A = 2 bond-tail traces",
  uses: [
    "prop:light-nuclei-a2-bond-tail",
    "prop:markov-trace-recursive-reducer",
    "prop:markov-trace-hecke-functional",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean (sibling `light-nuclei-a2-bond-tail.lean`, sorry-free): the four polynomial identities are " +
        "kernel-checked by running the word reducer (`bond_into_proton` and siblings). The narrative proof " +
        "explains the method and derives the factor z^2 - hz - 1 and the leading orders structurally.",
    },
  ],
});
