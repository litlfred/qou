import { table } from "../../schema/builders";
export default table({
  label: "tbl:stability-cubic-plot-table-data",
  title: "Predicted versus observed stable neutron numbers along the beta-stability cubic at $q_0$",
  uses: ["rem:stability-cubic-plot"],
  tags: ["extracted-table"],
});
