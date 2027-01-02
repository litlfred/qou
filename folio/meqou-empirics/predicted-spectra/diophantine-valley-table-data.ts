import { table } from "../../schema/builders";
export default table({
  label: "tbl:diophantine-valley-table-data",
  title: "Elements where the empirical valley-of-stability neutron-to-proton ratio $N/Z$ crosses rational thresholds",
  uses: ["rem:diophantine-valley"],
  tags: ["extracted-table"],
});
