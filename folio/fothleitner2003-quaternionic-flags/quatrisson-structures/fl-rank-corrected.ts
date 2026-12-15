import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-rank-corrected",
  title: "Lemma 3.6, corrected (the possible ranks)",
  proofs: ["prf:fl-rank-corrected"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Added on the author's card choice \"Both true versions, with Lean\" (2026-12-15). Proved in the narrative; not yet in Lean. On the author's card choice \"Do both\" (2026-12-15) the examples' Lean (`ranks_four_six_seven_occur`) moved to `prop:fl-rank-examples`, and the classification's Lean is tracked by qou-fl4r." },
  ],
  tracking: ["qou-fl4r"],
  uses: ["rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
