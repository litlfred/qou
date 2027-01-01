import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-dual-golden-node",
  renamedFrom: ["prf:golden-skew-dual-node"],
  of: "prop:bar-dual-golden-node",
  title: "Proof of the skew-dual golden node at $q = \\varphi^2$ under the bar involution $q \\leftrightarrow q^{-1}$",
  uses: ["prop:bar-dual-golden-node"],
  lean: { ref: "qou:QOU.Archimedean.golden_skew_dual_node" },
});
