import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-bessel-c-k-recurrence-cfinite",
  title: "Evidence for the $c_k$ recursion: the Hahn–Exton $q$-Bessel coefficients",
  uses: ["conj:q-beta-c-k-recursion-from-habiro-q-difference"],
  lean: {
    ref: "qou:QBesselContiguityRecurrence.qbessel_coeff_closed_form",
    validation: "validated",
  },
  computation: {
    engine: "sympy",
    script: "computations/qbeta/qbeta_qbessel_contiguity_cfinite.py",
    witness: "computations/qbeta/qbeta-qbessel-contiguity-cfinite.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      body: "Wires up the Lean proof of the first-order c_k recursion to the compute that checks its q-holonomic structure against the #1839 canonical values."
    }
  ]
});
