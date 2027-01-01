import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weight-block-ladder-q-laplacian",
  of: "prop:weight-block-ladder-q-laplacian",
  title: "Proof: The fields X_± shift weight blocks, and the q-Laplacian is bidiagonal on each",
  uses: ["prop:weight-block-ladder-q-laplacian"],
  lean: { ref: "qou:QOU.FluidDynamics.BlockLadder.weight_block_ladder" },
});
