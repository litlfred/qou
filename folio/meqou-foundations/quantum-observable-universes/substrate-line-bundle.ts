import { definition } from "../../schema/builders";

export default definition({
  label: "def:aether-line-bundle",
  defines: ["aether-line-bundle"],
  renamedFrom: ["def:substrate-line-bundle"],
  title:
    "The aether line bundle and the $\\mathbb{G}_m$-family of differentials",
  lean: {
    ref: "qou:SubstrateLineBundle",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "def:categorical-reeb", "def:weight-decomposition"],
  tags: [
    "line-bundle",
    "multiplicative-group",
    "projective",
    "aether",
    "family",
  ],
});
