import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e2-7-lean",
  title: "Erratum E2.7, formalised",
  interprets: "rem:kks-natural",
  uses: ["rem:kks-natural"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.kks_three_line_sum", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
