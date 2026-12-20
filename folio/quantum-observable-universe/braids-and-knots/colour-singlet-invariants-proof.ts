import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-singlet-invariants",
  title: "Proof that the colour singlets of V⊗3 are the U_q(gl_3)-invariants",
  uses: ["prop:colour-singlet-invariants", "prop:colour-singlet-flavour-generator"],
});
