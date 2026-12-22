import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e6-18-lean",
  title: "Erratum E6.18, formalised",
  interprets: "prop:weak-deformation-family",
  uses: ["prop:weak-deformation-family", "def:weak-deformation-data"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistAffineTorsion.affine_not_exists_data", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
