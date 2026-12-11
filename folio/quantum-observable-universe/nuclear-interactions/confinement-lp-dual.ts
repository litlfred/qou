import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-lp-dual",
  interprets: "prop:confinement-lp",
  title: "The dual of the confinement linear program",
  uses: ["prop:confinement-lp", "prop:frobenius-gram-matrix"],
  cites: ["bertsimas1997"],
  tags: ["linear-programming", "lp-duality", "confinement", "frobenius-dual"],
});
