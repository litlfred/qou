import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-dual-golden-node",
  renamedFrom: ["prop:golden-skew-dual-node"],
  title: "Skew-dual golden node at $q = \\varphi^2$ under the bar involution $q \\leftrightarrow q^{-1}$",
  lean: {
    ref: "qou:QOU.Archimedean.golden_skew_dual_node",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  proofs: ["prf:bar-dual-golden-node"],
  tags: [
    "golden-ratio",
    "bar-involution",
    "skew-symmetry",
    "elliptic-degeneration",
    "substrate-parameter",
  ],
});
