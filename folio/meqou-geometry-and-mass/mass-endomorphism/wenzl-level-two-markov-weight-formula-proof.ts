import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-level-two-markov-weight-formula",
  title: "Proof of prop:wenzl-level-two-markov-weight-formula",
  proves: "prop:wenzl-level-two-markov-weight-formula",
  uses: ["prop:wenzl-level-two-markov-weight-formula", "meqou-foundations:thm:jones-markov-trace", "prop:two-row-schur-weyl-markov-decomposition", "prop:markov-branching-three-term"],
  cites: ["wenzl1988", "macdonald1995"],
  tags: ["wenzl-weights", "schur-polynomial", "markov-trace", "partition"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "The recipe is derived from the hook form of the weights and from tr(1) = 1, in place of a cited principal specialisation (owner card 2027-01-01, option \"A Start now (Recommended)\"; proposal docs/audits/2027-01-01-schur-weyl-consolidation-proposal.md; bean qou-ptel). Statement and Lean reference unchanged." },
  ],
});
