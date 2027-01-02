import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polylog-weight-second-step",
  proofs: ["prf:polylog-weight-second-step"],
  title: "The filtration by weight grows at the second step",
  lean: { ref: "qou:PolylogWeight.exists_weight_two", validation: "not_checked" },
  uses: ["prop:polylog-weight-filtration"],
  cites: ["roy1992"],
  tags: ["goncharov-periods", "transcendence"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New. Roy, section 4, corollary 2, enters the Lean theorem as its only hypothesis. The statement was read in M. Waldschmidt, Variations on the six exponentials theorem, Theorem 2.1; the paper of Roy itself was not available. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed." },
  ],
});
