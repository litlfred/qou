import { remark } from "../../schema/builders";

export default remark({
  label: "rem:plancherel-weight-boundedness-comparison",
  interprets: "meqou-foundations:prop:split-hecke-plancherel-weights",
  title: "Comparison of the Plancherel weights with their values at $q_0$",
  uses: ["meqou-foundations:prop:split-hecke-plancherel-weights"],
});
