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
    { kind: "status", date: "2026-12-08", body: "Lean ref QOU.Confinement.collision_no_metastability (sibling collision-no-metastability.lean) states the first paragraph (allowed_iff_of_bottom; the gap as the truncated height difference $h(b) - h(a)$ in $\\mathbb{N}$, gap_eq_of_bottom; metastable_iff_global_min), its contrapositive, and the crossing-count instance of the second paragraph: on integer power vectors with height $\\sum_i |p_i|$ and moves changing one power by one, the zero vector is a bottom (crossCount_isBottom), with the same three conclusions. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
