import { proof } from "../../schema/builders";

export default proof({
  label: "prf:collision-gap-threshold",
  title: "Proof that a collision crosses a gap exactly when its energy covers it",
  uses: ["prop:collision-gap-threshold"],
  lean: { ref: "qou:QOU.Confinement.collision_gap_threshold" },
});
