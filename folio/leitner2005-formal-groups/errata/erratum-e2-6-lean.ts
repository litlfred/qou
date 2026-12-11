import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e2-6-lean",
  title: "Erratum E2.6, formalised",
  interprets: "def:weak-deformation-data",
  uses: ["def:weak-deformation-data"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.exists_isWeakDeformationData_iff", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
