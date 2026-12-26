import { proof } from "../../schema/builders";

export default proof({
  label: "prf:matrix-block-higman-norm",
  title: "Proof: matrix units sandwich a matrix into its trace",
  uses: ["lem:matrix-block-higman-norm"],
});
