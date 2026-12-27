import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:chain-ring-comparison",
  label: "rem:chain-ring-comparison-interpretation",
  title: "Parameter-free derivation chain and the factor of $1/2$",
  tags: [
    "comparison",
    "experimental",
    "theoretical",
    "ring-closure",
    "substrate-parameter",
  ],
  uses: [
    "conj:chain-ring-comparison",
    "def:aether-parameter",
    "def:vacuum-volume-scale",
    "rem:chain-ring-energy",
    "tbl:chain-ring-comparison-table1-data",
    "tbl:chain-ring-comparison-table2-data",
    "prop:no-free-scale",
  ],
});
