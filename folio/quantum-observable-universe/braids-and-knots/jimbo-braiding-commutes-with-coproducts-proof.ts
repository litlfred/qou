import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jimbo-braiding-commutes-with-coproducts",
  title: "Proof that the n-strand Jimbo braiding commutes with the U_q(gl_d) coproducts",
  uses: ["prop:jimbo-braiding-commutes-with-coproducts", "prop:colour-singlet-flavour-generator"],
});
