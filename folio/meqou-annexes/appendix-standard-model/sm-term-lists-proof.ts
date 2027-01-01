import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-term-lists",
  label: "prf:sm-term-lists",
  title: "Proof of the lists of terms",
  lean: { ref: "qou:QOU.StandardModel.TermLists.term_lists", validation: "leanok" },
  uses: ["prop:sm-term-lists", "prop:sm-many-body-terms", "prop:sm-grid-terms"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:39:55Z, verbatim: \"work where the q in the nuclear bond comes from, and complete lists of terms for masses, binding, alpha decay and the fine-structure constant.\" Epic qou-x2v3." },
  ],
});
