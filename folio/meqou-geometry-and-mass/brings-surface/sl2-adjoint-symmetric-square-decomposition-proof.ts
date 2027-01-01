import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sl2-adjoint-symmetric-square-decomposition",
  title: "Proof of prop:sl2-adjoint-symmetric-square-decomposition",
  proves: "prop:sl2-adjoint-symmetric-square-decomposition",
  tags: ["sl2-representation", "symmetric-square", "clebsch-gordan"],
  uses: ["prop:sl2-adjoint-symmetric-square-decomposition", "meqou-foundations:prop:su2-clebsch-gordan"],
});
