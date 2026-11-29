import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-no-metastability",
  title: "Free tunnelling leaves no metastable confined states",
  lean: { ref: "qou:ToricConicOpt.CollisionBarrier.metastable_iff_global_min",
    validation: "not_checked",
  },
  uses: ["def:collision-transition", "prop:collision-gap-threshold"],
  tags: ["confinement", "collision", "energy-landscape", "tunnelling", "negative-result"],
});
