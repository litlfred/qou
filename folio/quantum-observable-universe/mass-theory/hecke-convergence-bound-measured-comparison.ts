import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-convergence-bound-measured-comparison",
  interprets: "rem:hecke-convergence-bound",
  title: "Measured comparison: the fitted Hecke convergence rate",
  uses: ["rem:hecke-convergence-bound"],
  tags: ["convergence", "hecke-level", "mass-formula", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the fitted constants C = 0.001, r = 4.0, the H₃–H₅ errors and the level-11 evaluation from the former Lean theorem hecke_convergence_bound (predictedMAE 11 < 2e-8 by norm_num), which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Fitted values are labelled as fits; no Lean." },
  ],
});
