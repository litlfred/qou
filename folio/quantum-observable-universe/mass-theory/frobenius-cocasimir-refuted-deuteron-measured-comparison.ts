import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-cocasimir-refuted-deuteron-measured-comparison",
  title:
    "Measured comparison: the co-Casimir $\\Delta_\\lambda$ sum against the deuteron target",
  interprets: "rem:frobenius-cocasimir-refuted-deuteron",
  uses: ["rem:frobenius-cocasimir-refuted-deuteron"],
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_h3a_co_casimir.py",
    witness: "computations/rho-k-h3a-co-casimir.witness.json",
    status: "verified",
  },
  tags: ["delta-lambda", "co-casimir", "deuteron", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the computed co-Casimir sum, the measured deuteron target and the closure gap from the Lean file DeltaLambdaRefutation.lean and from rem:frobenius-cocasimir-refuted-deuteron, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean. Figures are 12-figure truncations of the 50-digit witness, regenerated 2026-10-05 at the proton pin." },
  ],
});
