import { proof } from "../../schema/builders";

export default proof({
  label: "prf:relaxed-vertex-rounding",
  renamedFrom: ["meqou-annexes:prf:relaxed-vertex-rounding"],
  title: "Proof: comparing value-zero mixtures on edges by slopes, over an ordered ring",
  lean: { ref: "qou:QOU.Optimization.RelaxedVertexRounding.relaxed_vertex_rounding" },
  uses: ["prop:relaxed-vertex-rounding"],
});
