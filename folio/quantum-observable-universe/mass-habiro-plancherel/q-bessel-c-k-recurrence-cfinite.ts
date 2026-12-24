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
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: Step 4 asserted that the ladder kernel is a q-Bessel object without a constant-coefficient recurrence, in a remark offered in support of a conjecture that asserts such a recurrence. \"Never C-finite\" was asserted without proof; Step 4 now proves it, and the remark says that the two hypotheses exclude each other." },
    {
      kind: "status",
      body: "Wires up the Lean proof of the first-order c_k recursion to the compute that checks its q-holonomic structure against the #1839 canonical values."
    }
  ]
});
