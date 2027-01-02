import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:growing-a-partition-one-box-at-a-time",
  title: "Growing a partition one box at a time",
  lean: { ref: "qou:QOU.QPlancherelProcess.feray_meliot_proposition_2_1" },
  proofs: ["prf:growing-a-partition-one-box-at-a-time"],
  uses: ["prop:q-plancherel-measure-conjugation-identities"],
  cites: ["kerov1992-q-hook-walk", "feray-meliot2012"],
  tags: ["q-plancherel-measure", "partitions", "hook-lengths", "markov-chain", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 12). Lean: BraidKnotOctonion/QPlancherelProcess.lean and BraidKnotOctonion/HookProductAddBox.lean. Item 1 is sum_row_cleared and sum_col_cleared; item 2 is feray_meliot_proposition_2_1 with law, and its first equation is also sum_row, which needs only the units up to n + 1; item 3 is transition_nonneg and law_eq. Lean shows that the weights are not negative; that they are positive is shown only on the page. Lean numbers the rows and columns from 0. Lean takes another way to item 1: it uses the branching rule for the principal value of a Schur polynomial for two numbers of variables, and solves the two equations for the two sums. The docstring in Lean calls the source Definition-Proposition 2.1; in the arXiv version it is number 1, in Section 2.1. Not in Lean: the example, and the Markov chain as a random process (Lean has the weights and the laws)." },
  ],
});
