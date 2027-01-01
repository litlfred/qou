import { proof } from "../../schema/builders";

export default proof({
  label: "prf:golden-quartet-galois",
  title: "Proof of Golden quartet $\\{1/\\varphi, -\\varphi, \\varphi, -1/\\varphi\\}$ as the root set of $x^4 - 3x^2 + 1$",
  uses: ["prop:golden-quartet-galois"],
});
