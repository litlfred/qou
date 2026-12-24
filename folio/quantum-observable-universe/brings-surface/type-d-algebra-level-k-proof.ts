import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-d-algebra-level-k",
  title: "Proof that $L_0 \\oplus L_k$ is a commutative separable algebra",
  uses: ["prop:type-d-algebra-level-k", "prop:separable-algebras-level-k"],
});
