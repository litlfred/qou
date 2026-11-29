import { table } from "../../schema/builders";
export default table({
  label: "tbl:mass-comparison-table-table3-data",
  title: "Unbound constituent-nucleon sums versus observed light-nuclear masses and binding energies",
  uses: ["rem:mass-comparison-table"],
  tags: ["extracted-table"],
  computation: {
    engine: "mpmath",
    script: "computations/master_atlas_jacobian_80dps.py",
    witness: "computations/master-atlas-80dps.witness.json",
    status: "verified",
  },
});
