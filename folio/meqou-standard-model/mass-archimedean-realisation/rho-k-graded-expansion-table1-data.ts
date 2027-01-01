import { table } from "../../schema/builders";
export default table({
  label: "tbl:rho-k-graded-expansion-table1-data",
  title: "Evaluated graded pieces of the categorical density $\\rho_K$ across light nuclei",
  uses: ["rem:rho-k-graded-expansion"],
  tags: ["extracted-table"],
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_graded_atomic_mass.py",
    witness: "computations/rho-k-graded-atomic-mass.witness.json",
    status: "verified",
  },
});
