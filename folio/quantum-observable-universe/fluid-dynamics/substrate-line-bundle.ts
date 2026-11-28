import { definition } from "../../schema/builders";

export default definition({
  label: "def:aether-line-bundle",
  defines: ["aether-line-bundle"],
  renamedFrom: ["def:substrate-line-bundle"],
  title:
    "The aether line bundle and the $\\mathbb{G}_m$-family of differentials",
  lean: {
    ref: "qou:QOU.FluidDynamics.SubstrateLineBundle",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter"],
  tags: [
    "line-bundle",
    "multiplicative-group",
    "projective",
    "aether",
    "family",
  ],
});
