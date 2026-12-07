import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-no-metastability",
  title: "Free tunnelling leaves no metastable confined states",
  lean: { ref: "qou:QOU.Confinement.collision_no_metastability",
    validation: "not_checked",
  },
  uses: ["def:collision-transition", "prop:collision-gap-threshold"],
  tags: ["confinement", "collision", "energy-landscape", "tunnelling", "negative-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Lean ref repointed from the unresolved ToricConicOpt.CollisionBarrier.metastable_iff_global_min to QOU.Confinement.collision_no_metastability (sibling collision-no-metastability.lean), which states both sentences of the first paragraph (allowed_iff_of_bottom, metastable_iff_global_min). The second paragraph (the crossing count admits a bottom) is not formalised (bean qou-4b23). Sorry-free; axioms propext, Quot.sound." },
  ],
});
