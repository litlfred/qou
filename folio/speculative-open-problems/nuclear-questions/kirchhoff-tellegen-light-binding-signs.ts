import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kirchhoff-tellegen-light-binding-signs",
  renamedFrom: ["meqou-standard-model:rem:kirchhoff-tellegen-light-binding-signs"],
  interprets: "prop:kirchhoff-tellegen-ckm-light-binding",
  title: "Conditional light-binding signs",
  uses: [
    "prop:kirchhoff-tellegen-ckm-light-binding",
    "rem:kirchhoff-tellegen-port-reduction-reading",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["ame2020"],
  tags: ["nuclear-binding", "dineutron", "deuteron", "triton", "three-body-force"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \", with no Lean\" (the numerical evaluation is not machine-checked)." },
  ],
});
