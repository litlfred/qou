import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ground-ring-char-p-normalisations",
  renamedFrom: ["rem:base-ring-normalisation-constraint"],
  title: "Characteristic-$p$ obstructions to inverting $[3]$ and $2q - 1$ in the universal ground ring",
  lean: {
    ref: "qou:QOU.Core.QStepIdentities.zmod13_three_zero",
  },
  uses: ["prop:ground-ring-q-step-identities"],
  tags: ["ground-ring", "characteristic-p", "normalisation", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`rem:base-ring-normalisation-constraint`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`remark`) and source `lean` validation mark preserved.",
    },
  ],
});
