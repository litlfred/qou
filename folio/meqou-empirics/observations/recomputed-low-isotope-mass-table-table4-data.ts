import { table } from "../../schema/builders";
export default table({
  label: "tbl:recomputed-low-isotope-mass-table-table4-data",
  title: "Summary of low-isotope Markov-trace evaluation paths at the proton-pinned aether deformation parameter $q_0$",
  uses: ["rem:recomputed-low-isotope-mass-table"],
  tags: ["extracted-table"],
  computation: {
    engine: "mpmath",
    script: "computations/tr_m_q_hecke_seminormal.py",
    witness: [
      "computations/tr-m-q-hecke-seminormal.witness.json",
      "computations/atomic-tr-m-mpfr-50dps-proton.witness.json",
      "computations/low-isotope-mass-table.witness.json",
    ],
    status: "verified",
  },
});
