import { table } from "../../schema/builders";
export default table({ label: "tbl:recomputed-low-isotope-mass-table-table2-data", title: "Leading-order recomputed masses versus CODATA values and binding energies for $p, n, D, T, {}^3\\mathrm{He}$", uses: ["rem:recomputed-low-isotope-mass-table"], tags: ["extracted-table"],
  computation: { engine: "mpmath", script: "computations/low_isotope_lo_constituent_table.py", witness: "computations/low-isotope-lo-constituent-table.witness.json", status: "verified" } });
