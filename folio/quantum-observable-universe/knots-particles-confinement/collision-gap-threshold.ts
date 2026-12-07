import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-gap-threshold",
  title: "A collision crosses a gap exactly when its energy covers it",
  lean: { ref: "qou:QOU.Confinement.collision_gap_threshold",
    validation: "not_checked",
  },
  uses: ["def:collision-transition"],
  tags: ["confinement", "collision", "energy-landscape", "tunnelling", "detailed-balance"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean ref repointed from the unresolved ToricConicOpt.CollisionBarrier.allowed_iff_gap_le to QOU.Confinement.collision_gap_threshold (sibling collision-gap-threshold.lean), which states all five items; item 4 is the new gap_reverse. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
