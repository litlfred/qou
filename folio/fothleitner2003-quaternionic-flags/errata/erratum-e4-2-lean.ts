import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e4-2-lean",
  title: "Erratum E4.2, formalised",
  interprets: "hp1-radial-factor",
  uses: ["hp1-radial-factor"],
  lean: { ref: "fothleitner2003:FothLeitner2003.HP1.printed_g_ne", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
