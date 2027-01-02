import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rough-shear-flow",
  title: "A shear flow with a jump is singular on a surface and survives the limit of zero viscosity",
  proofs: ["prf:rough-shear-flow"],
  lean: { ref: "qou:QOU.FluidDynamics.RoughShear.rough_shear_flow" },
  uses: [],
  tags: ["weak-limit", "euler", "singular-set", "counterexample"],
});
