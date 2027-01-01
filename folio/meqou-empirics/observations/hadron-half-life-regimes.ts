import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:def:hadron-half-life",
  label: "rem:hadron-half-life-regimes",
  title: "Half-life regimes and the $q$-landscape",
  tags: [
    "half-life",
    "beta-decay",
    "substrate-parameter",
    "limiting-behaviour",
    "drip-line",
  ],
  uses: ["meqou-standard-model:def:hadron-half-life"],
});
