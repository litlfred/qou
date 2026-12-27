import { proof } from "../../schema/builders";

export default proof({
  label: "prf:enstrophy-near-one-finite-or-infinite",
  of: "prop:enstrophy-near-one-finite-or-infinite",
  title: "Proof: When the enstrophy is finite at a parameter infinitely close to 1",
  uses: ["prop:enstrophy-near-one-finite-or-infinite"],
  lean: { ref: "qou:QOU.FluidDynamics.gevrey_grade_zero" },
});
