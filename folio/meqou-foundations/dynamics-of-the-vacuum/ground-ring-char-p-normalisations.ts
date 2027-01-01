import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ground-ring-char-p-normalisations",
  title: "Characteristic-$p$ obstructions to inverting $[3]$ and $2q - 1$ in the universal ground ring",
  lean: {
    ref: "qou:QOU.Core.QStepIdentities.zmod13_three_zero",
    validation: "leanok",
  },
  uses: ["prop:ground-ring-q-step-identities"],
  tags: ["ground-ring", "characteristic-p", "normalisation", "markov-trace"],
});
