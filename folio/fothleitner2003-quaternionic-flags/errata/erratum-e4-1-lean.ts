import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e4-1-lean",
  title: "Erratum E4.1, formalised",
  interprets: "sp2-commutator-table",
  uses: ["sp2-commutator-table"],
  lean: { ref: "fothleitner2003:FothLeitner2003.Sp2.paper_comm_S_E_false", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
