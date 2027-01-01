import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nucleon-ordering-factorization-channels",
  interprets: "prop:nucleon-ordering-factorization",
  title: "Channel weights, crossing matrices and the search cost",
  uses: ["prop:nucleon-ordering-factorization", "meqou-foundations:thm:jones-markov-trace"],
  tags: ["wedderburn-artin", "transfer-matrix", "ordering"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"None of it is formalised.\"" },
  ],
});
