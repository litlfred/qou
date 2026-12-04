import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e6-30-lean",
  title: "Erratum E6.30, formalised",
  interprets: "ex:sl2-coordinates",
  uses: ["ex:sl2-coordinates"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.E630_entry", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
