import { proof } from "../../schema/builders";

export default proof({
  label: "prf:golden-skew-dual-node",
  title: "Proof of Skew-dual golden node at $q = \\varphi^2$ under the bar involution $q \\leftrightarrow q^{-1}$",
  uses: ["prop:golden-skew-dual-node"],
});
