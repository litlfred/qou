import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cascade-termination-light-cone",
  renamedFrom: ["meqou-annexes:prf:cascade-termination-light-cone"],
  title: "Proof: cascades of improving moves terminate under a potential, and synchronous local updates have a light cone",
  lean: { ref: "qou:QOU.Optimization.ChainReaction.cascade_termination_light_cone" },
  uses: ["prop:cascade-termination-light-cone"],
});
