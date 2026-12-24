import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e5-9-lean",
  title: "Erratum E5.9, formalised",
  interprets: "rem:s-polynomials",
  uses: ["rem:s-polynomials"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.sPoly_S2_expand", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
