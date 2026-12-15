import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-rank-corrected",
  title: "Lemma 3.6, corrected (which ranks occur)",
  proofs: ["prf:fl-rank-corrected"],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankCorrected.ranks_four_six_seven_occur", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Added on the author's card choice \"Both true versions, with Lean\" (2026-12-15). Lean covers the three examples (ranks 4, 6, 7: `rankOf_dec`, `RankErratum.rank_xi`, `rankOf_xi7`); the general bound (no rank 1, 2, 3 or 5) is proved in the narrative and is not yet in Lean. Lean-direct exit 0 with `-DautoImplicit=false -s 65536` (lean 4.24.0, Mathlib f897ebc); `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  uses: ["rank-of-quatrisson", "rem:rank-divisible-by-four-withdrawn"],
  cites: ["fothleitner2003"],
});
