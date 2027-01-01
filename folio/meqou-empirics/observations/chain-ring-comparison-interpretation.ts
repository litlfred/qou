import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:conj:chain-ring-comparison",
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
    "meqou-standard-model:conj:chain-ring-comparison",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:def:vacuum-volume-scale",
    "meqou-standard-model:rem:chain-ring-energy",
    "tbl:chain-ring-comparison-table1-data",
    "tbl:chain-ring-comparison-table2-data",
    "meqou-standard-model:prop:no-free-scale",
  ],
});
