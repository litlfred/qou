import { definition } from "../../schema/builders";

export default definition({
  label: "def:hecke-strand",
  title: "Hecke strand",
  defines: ["hecke-strand"],
  tags: ["exterior-power", "degree", "hecke", "pre-transcription"],
  lean: { ref: "qou:QOU.StandardModel.HasTwoEigenvalues", validation: "leanok" },
  uses: ["def:strand-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Factored out of def:standard-model as a standalone Vol 0 definition right before prop:two-eigenvalue-strand. Lean: QOU.StandardModel.HasTwoEigenvalues (QOU/StandardModel/StandardModelComplete.lean) captures the two-eigenvalue quadratic crossing relation with invertible quantum integers up to degree k." },
  ],
});
