import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e6-29-lean",
  title: "Erratum E6.29, formalised",
  interprets: "rem:change-of-ordering",
  uses: ["rem:change-of-ordering"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.antiHom_commutator", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
