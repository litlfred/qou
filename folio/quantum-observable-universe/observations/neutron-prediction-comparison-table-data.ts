import { table } from "../../schema/builders";
export default table({
  label: "tbl:neutron-prediction-comparison-table-data",
  title: "Distribution of neutron-number discrepancies $|\\Delta n|$ along the valley of stability ($Z \\le 103$)",
  uses: ["prop:neutron-prediction-comparison"],
  tags: ["extracted-table"],
});
