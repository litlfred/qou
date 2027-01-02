import { table } from "../../schema/builders";
export default table({
  label: "tbl:q-stability-ranges-table-data",
  title: "Admissible intervals $[q_{\\min}, q_{\\max}]$ preserving predicted stable neutron numbers $n_{\\mathrm{pred}}$",
  uses: ["rem:q-stability-ranges"],
  tags: ["extracted-table"],
});
