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
    { kind: "status", date: "2026-12-08", body: "Lean ref QOU.Confinement.collision_gap_threshold (sibling collision-gap-threshold.lean) states all five items; item 4 is gap_reverse, and item 5 adds the least joining ceiling joinHt with joinHt_self, max_le_joinHt, joinHt_symm and joinHt_le_max (a pseudo-ultrametric on each class of joined states). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
