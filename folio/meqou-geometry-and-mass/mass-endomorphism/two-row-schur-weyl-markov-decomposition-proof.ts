import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-schur-weyl-markov-decomposition",
  title: "Proof of prop:two-row-schur-weyl-markov-decomposition",
  proves: "prop:two-row-schur-weyl-markov-decomposition",
  uses: ["prop:two-row-schur-weyl-markov-decomposition", "meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  cites: ["jimbo1986", "macdonald1995", "jones1987"],
  tags: ["schur-weyl", "markov-trace", "two-row-partitions", "hecke-algebra"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "The decomposition is cited from the Jones-Markov theorem, whose block statement has weaker hypotheses, in place of repeating its computation (owner card 2027-01-01, option \"A Start now (Recommended)\"; proposal docs/audits/2027-01-01-schur-weyl-consolidation-proposal.md; bean qou-ptel). Statement and Lean reference unchanged." },
  ],
});
