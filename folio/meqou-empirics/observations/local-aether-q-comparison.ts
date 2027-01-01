import { remark } from "../../schema/builders";

export default remark({
  label: "rem:local-aether-q-comparison",
  interprets: "meqou-standard-model:prop:local-aether-q",
  title: "Comparison of the local aether deformation parameter with measurement",
  uses: ["meqou-standard-model:prop:local-aether-q"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21943 (QOU.Gravity.EquivalencePrincipleYukawaAndDilatonQBridge; " +
        "witness equivalence-principle-yukawa-and-dilaton-q.witness.json): MICROSCOPE 2022 WEP " +
        "bound |xi_q| <= 4.94e-13 (11.4 decades sharper than G191-B2B), non-degenerate 2-channel " +
        "MICROSCOPE + Eot-Wash determinant (|det| = 8.914e-6, <= 2.17e-11), and exponential " +
        "sub-mm Yukawa clearance of the Gross-Pitaevskii Planck wall and SU(7)_dark; F26 (G_N) " +
        "remains explicitly open.",
    },
  ],
});
