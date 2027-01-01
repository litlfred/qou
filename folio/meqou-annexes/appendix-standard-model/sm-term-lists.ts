import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-term-lists",
  title: "Lists of terms for masses, binding, alpha decay and charge loops",
  tags: ["completeness", "mass", "binding", "alpha-decay", "fine-structure"],
  proofs: ["prf:sm-term-lists"],
  lean: { ref: "qou:QOU.StandardModel.TermLists.term_lists", validation: "leanok" },
  uses: ["prop:sm-many-body-terms", "prop:sm-grid-terms", "meqou-standard-model:prop:sm-constituents-complete"],
  cites: ["weinberg1979"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 19:39:55Z, verbatim: \"work where the q in the nuclear bond comes from, and complete lists of terms for masses, binding, alpha decay and the fine-structure constant.\" The formula-by-formula reading is rem:sm-term-completeness-by-formula. Epic qou-x2v3." },
  ],
});
