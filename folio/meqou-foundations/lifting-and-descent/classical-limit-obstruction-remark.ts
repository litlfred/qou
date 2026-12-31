import { remark } from "../../schema/builders";

export default remark({
  label: "rem:classical-limit-obstruction-remark",
  title: "The obstruction as a deformation obstruction",
  interprets: "def:classical-limit-obstruction",
  tags: ["definition-commentary"],
  uses: [
    "def:classical-limit-obstruction",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21982 (QOU.StandardModel.OpenFTableWave2RemainingSeamsClosureBridge; " +
        "witness open-ftable-wave2-remaining-seams.witness.json): completes 100% (9/9) F41-F49 " +
        "Stage-T2 closures and constructive no-go obstructions for F43 (pion-cloud axial dressing), " +
        "F46 (Q_beta^5 phase space), F47 (qou-d0g7 universal q > 1 VMD ordering & IR cut), F31 " +
        "(unit-weight shift), F36 (Haar positivity), and F26 (exponential hierarchy sensitivity), " +
        "kept strictly particle-free in Vol 1 prose.",
    },
  ],
});
