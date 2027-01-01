import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-seifert-alexander",
  title: "Proof that the Seifert form of $T(2, 2g+1)$ is unimodular and its continuant divides $X^{2n}-1$",
  uses: ["prop:torus-knot-seifert-alexander", "meqou-foundations:prop:one-variable-alexander-torus"],
});
