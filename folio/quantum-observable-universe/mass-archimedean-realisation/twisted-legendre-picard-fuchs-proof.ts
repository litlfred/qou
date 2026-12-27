import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-legendre-picard-fuchs",
  title: "Proof: the twisted Legendre period satisfies Gauss's hypergeometric equation with parameters $(\\alpha, 3\\alpha - 1, 2\\alpha)$",
  uses: ["prop:twisted-legendre-picard-fuchs"],
});
