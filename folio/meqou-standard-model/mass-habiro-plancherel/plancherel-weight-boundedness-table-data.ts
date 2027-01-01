import { table } from "../../schema/builders";
export default table({
  label: "tbl:plancherel-weight-boundedness-table-data",
  title: "Classical Plancherel weights $w_\\lambda = (\\dim V_\\lambda)^2/n!$ and partition depths at $n = 3$",
  uses: ["meqou-foundations:prop:split-hecke-plancherel-weights"],
  tags: ["extracted-table"],
});
