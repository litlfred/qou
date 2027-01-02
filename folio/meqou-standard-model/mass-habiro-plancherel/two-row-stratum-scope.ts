import { remark } from "../../schema/builders";

export default remark({
  label: "rem:two-row-stratum-scope",
  title: "The two-row stratum: SU(2) image, whole support of the trace, indexing",
  interprets: "def:two-row-stratum",
  uses: ["def:two-row-stratum", "meqou-foundations:thm:jones-markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:two-row-stratum (bean cldt, clarity-defn-tight): the structural-significance, scope, indexing and empirical-use paragraphs, unchanged." },
  ],
});
