import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fl-leaves-are-dressing-orbits-withdrawn",
  title: "Theorem 7.2 (withdrawn)",
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "False for n >= 2 (erratum E7.1, settled by the author 2026-12-22). Lean: `LeafRank.exists_odd_rank`, a point of Sp(n) at which kappa has odd rank; by Definition 3.7 the rank at a point of a leaf is divisible by 4, so no leaf passes through it." },
  ],
  lean: { ref: "fothleitner2003:FothLeitner2003.LeafRank.exists_odd_rank", validation: "leanok" },
  uses: ["def:fl-dressing-action", "fl-flag-lambda", "conj:fl-leaves-in-cells"],
  cites: ["fothleitner2003"],
});
