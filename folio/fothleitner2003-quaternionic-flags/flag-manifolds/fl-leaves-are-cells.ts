import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-leaves-are-cells-withdrawn",
  title: "Theorem 5.7 (withdrawn)",
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "False for n >= 3 (erratum E5.3, settled by the author 2026-12-19). Lean, for every n >= 3 and every pair of neighbouring rows: the rank of aleph at the counterexample is not 4, the dimension of the cell: `LeafRank.theorem_5_7_false`; that a leaf has the dimension of the rank is Definition 3.7; see `rem:erratum-e5-3-lean`. The corrected theorem is `thm:fl-leaves-are-cells-corrected`." },
  ],
  lean: { ref: "fothleitner2003:FothLeitner2003.LeafRank.theorem_5_7_false", validation: "leanok" },
  uses: ["prop:fl-bruhat-quatrisson-flag", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
