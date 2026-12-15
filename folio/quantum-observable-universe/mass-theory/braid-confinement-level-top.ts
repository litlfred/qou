import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-confinement-level-top",
  title: "Every braid lies only in the top level of the block-idempotent confinement filtration",
  uses: ["prop:gs-graded-markov-trace-existence"],
  proofs: ["prf:braid-confinement-level-top"],
  lean: { ref: "qou:QOU.Core.BlockIdempotentTraceHecke" },
  tags: ["confinement", "block-idempotent", "filtration", "hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Added with the owner's card tap 19:43:23Z 2026-12-15, verbatim option \"Prove the collapse, bin the three\" on \"Every braid sits at the top confinement level. What should happen to the grading and truncation conjectures?\" (thread \"Derive conjectures from braid relations\"). The two KLR grading-correspondence conjectures and the energy truncation bound were moved to the Recycle Bin (fsh-guts/retired-blocks/2026-12-15-confinement-level-collapse/) because under this result their confinement level is the top level for every braid. Lean: `QOU.BlockIdempotentTrace.Blocks.P_eq_one_of_unit_mem`, `QOU.BlockIdempotentTrace.word_level_top`." },
  ],
});
