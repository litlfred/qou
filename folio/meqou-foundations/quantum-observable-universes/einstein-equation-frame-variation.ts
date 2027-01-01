import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:einstein-equation-frame-variation",
  renamedFrom: ["conj:variational-einstein-yang-mills"],
  title: "The Einstein equation from varying the frame",
  lean: { ref: "qou:QOU.Gravity.FrobeniusFormVariation.frame_equation" },
  proofs: ["prf:einstein-equation-frame-variation"],
  uses: ["def:categorical-action", "prop:palatini-trace-reversal", "prop:qou-canonical-action"],
  tags: ["variational", "einstein", "palatini"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces item 1 of `conj:variational-einstein-yang-mills` (bean qou-veym), which varied the Frobenius form; that variation gives no Einstein equation (prop:frobenius-form-variation). Item 2 is prop:yang-mills-twisted. Audit: docs/audits/2026-12-27-einstein-yang-mills-variation.md." },
  ],
});
