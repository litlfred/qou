import { proof } from "../../schema/builders";

export default proof({
  label: "prf:enstrophy-step-bounds",
  of: "prop:enstrophy-step-bounds",
  title: "Proof: Growth bounds for the enstrophy in discrete time",
  uses: ["prop:enstrophy-step-bounds"],
  lean: { ref: "qou:QOU.FluidDynamics.LowModeBlock.enstrophy_step_bounds" },
});
