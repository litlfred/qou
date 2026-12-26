import { proof } from "../../schema/builders";

export default proof({
  label: "prf:s5-equivariant-torus-knots",
  title: "Proof of $S_5$-equivariant torus-knot embeddings: the $\\mathbb{Z}_s$ and monodromy tests",
  uses: ["prop:s5-equivariant-torus-knots"],
  lean: { ref: "qou:QOU.s5_torus_knot_tests" },
});
