import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-rank-examples",
  title: "Ranks 4, 6 and 7 occur",
  proofs: ["prf:fl-rank-examples"],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankCorrected.ranks_four_six_seven_occur", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Split from `prop:fl-rank-corrected` on the author's card choice \"Do both\" (2026-12-15), so that the Lean ref states exactly what it proves. Lean: `rankOf_dec`, `RankErratum.rank_xi`, `rankOf_xi7`, combined in `ranks_four_six_seven_occur`. Lean-direct exit 0 with `-DautoImplicit=false -s 65536` (lean 4.24.0, Mathlib f897ebc); `#print axioms` shows only propext, Classical.choice, Quot.sound. The step from a constant 4-vector to a quatrisson structure is not formalised." },
  ],
  uses: ["rank-of-quatrisson", "prop:fl-rank-corrected", "rem:rank-divisible-by-four-withdrawn"],
  cites: ["fothleitner2003"],
});
