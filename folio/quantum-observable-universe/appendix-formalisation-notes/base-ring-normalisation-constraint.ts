import { remark } from "../../schema/builders";

export default remark({
  label: "rem:base-ring-normalisation-constraint",
  lean: { ref: "qou:QOU.Core.QStepIdentities.zmod13_three_zero" },
  title: "Which normalisations live in the ground ring",
  uses: ["rem:commring-constructivist-trust-boundary", "prop:q-step-identities"],
  tags: ["ground-ring", "characteristic-p", "normalisation", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Claim register rows P4, P5 (bean qou-cpgt). Lean, sorry-free, standard axioms: `QOU/Core/QStepIdentities.lean` (`two_isUnit`, `zmod13_input`, `zmod13_three_zero`, `zmod7_input`, `zmod7_two_q_sub_one`). Correction to the register: the $\\mathbb Z/13$ countermodel is $q = 3$ (where $1 + q + q^2 = 13$), not $q = 4$. Cross-links: the colour-measure question (Q6) and the fidelity chart $\\hat R_k$ of front F10h.",
    },
  ],
});
