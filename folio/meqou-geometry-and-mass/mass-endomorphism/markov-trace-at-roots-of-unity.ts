import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-at-roots-of-unity",
  title: "The values of the Markov trace at the roots of unity of order $2p$",
  lean: { ref: "qou:QOU.MassTheory.TraceAtRootsOfUnity.value_at_root", validation: "validated" },
  uses: ["prop:markov-trace-hecke-functional"],
  tags: ["markov-trace", "root-of-unity", "habiro", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): split off from conj:qou-motivic-galois-instance. Lean: isUnit_factor_at_root and value_at_root (items 1 and 2), no_value_at_two (item 3)." },
  ],
});
