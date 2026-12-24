import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e5-4-lean",
  title: "Erratum E5.4, formalised",
  interprets: "prop:fl-bruhat-quatrisson-flag",
  uses: ["prop:fl-bruhat-quatrisson-flag"],
  lean: { ref: "fothleitner2003:FothLeitner2003.BruhatQuatrisson.prop_5_1_false", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound for `prop_5_1_false`; the as-printed statement adds sorryAx, as the erratum pair requires." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
