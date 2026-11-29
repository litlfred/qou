import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:collision-gap-threshold",
  title: "A collision crosses a gap exactly when its energy covers it",
  lean: { ref: "qou:ToricConicOpt.CollisionBarrier.allowed_iff_gap_le",
    validation: "not_checked",
  },
  uses: ["def:collision-transition"],
  tags: ["confinement", "collision", "energy-landscape", "tunnelling", "detailed-balance"],
});
