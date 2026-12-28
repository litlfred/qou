import { proof } from "../../schema/builders";

export default proof({
  label: "prf:matrix-block-higman-norm",
  title: "Proof: matrix units sandwich a matrix into its trace",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.matrix_block_higman_norm" },
  uses: ["lem:matrix-block-higman-norm"],
});
