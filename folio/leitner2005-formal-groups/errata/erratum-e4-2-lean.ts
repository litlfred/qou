import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e4-2-lean",
  title: "Erratum E4.2, formalised",
  interprets: "def:formal-group-law",
  uses: ["def:formal-group-law"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.printedInverseCondition_vacuous", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
