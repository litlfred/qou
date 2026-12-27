import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-e5-3-lean",
  title: "Erratum E5.3, formalised",
  interprets: "rem:fl-leaves-are-cells-withdrawn",
  uses: ["rem:fl-leaves-are-cells-withdrawn"],
  lean: { ref: "fothleitner2003:FothLeitner2003.LeavesErratum.theorem_5_7_false", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Lean-direct exit 0 with `-DautoImplicit=false -s 65536`; `#print axioms` shows only propext, Classical.choice, Quot.sound for `theorem_5_7_false`, `rank_aleph_eq_twelve` and `phi_eq_conj`; `theorem_5_7_as_printed` adds sorryAx, as the erratum pair requires." },
  ],
  tags: ["erratum", "lean"],
  cites: ["fothleitner2003"],
});
