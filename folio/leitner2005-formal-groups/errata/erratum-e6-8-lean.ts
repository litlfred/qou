import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e6-8-lean",
  title: "Erratum E6.8, formalised",
  interprets: "rem:no-biderivation",
  uses: ["rem:no-biderivation"],
  lean: { ref: "leitner2005:Leitner2005.Thesis.E68_coeffs_vanish", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitner2005"],
});
