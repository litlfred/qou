import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e6-28-lean",
  title: "Erratum E6.28, formalised",
  interprets: "ex:upper-triangular",
  uses: ["ex:upper-triangular"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.E628_one_add_X_sq_ne_one", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
