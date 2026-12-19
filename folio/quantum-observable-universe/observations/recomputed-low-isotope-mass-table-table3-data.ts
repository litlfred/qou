import { table } from "../../schema/builders";
export default table({ label: "tbl:recomputed-low-isotope-mass-table-table3-data", title: "Per-basis-channel neutron–proton normal-form differences $\\Delta_i$ and Markov-weighted energy contributions", uses: ["rem:recomputed-low-isotope-mass-table"], tags: ["extracted-table"],
  computation: { engine: "mpmath", script: "computations/low_isotope_np_channel_table.py", witness: "computations/low-isotope-np-channel-table.witness.json", status: "verified" } });
