import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-form-variation",
  title: "Varying the Frobenius form gives no Einstein equation",
  lean: { ref: "qou:QOU.Gravity.FrobeniusFormVariation.einstein_iff" },
  proofs: ["prf:frobenius-form-variation"],
  uses: ["def:categorical-action", "prop:variational-equations", "prop:qou-canonical-action"],
  tags: ["variational", "einstein", "frobenius-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces the reading of item 1 of `conj:variational-einstein-yang-mills` (bean qou-veym). Audit: docs/audits/2026-12-27-einstein-yang-mills-variation.md." },
  ],
});
