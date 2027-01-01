import { remark } from "../../schema/builders";

export default remark({
  label: "rem:base-ring-normalisation-constraint",
  lean: { ref: "qou:QOU.Core.QStepIdentities.zmod13_three_zero" },
  title: "Which normalisations live in the ground ring",
  uses: ["meqou-foundations:prop:ground-ring-char-p-normalisations", "rem:commring-constructivist-trust-boundary", "prop:q-step-identities"],
  tags: ["ground-ring", "characteristic-p", "normalisation", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Claim register rows P4, P5 (bean qou-cpgt). Lean, sorry-free, standard axioms: `QOU/Core/QStepIdentities.lean` (`two_isUnit`, `zmod13_input`, `zmod13_three_zero`, `zmod7_input`, `zmod7_two_q_sub_one`). Convention: $[3]$ is the symmetric $q^2 + 1 + q^{-2}$ used in $\\tau(P_k) = [k+1]/[2]^k$; it vanishes at $(\\mathbb Z/13, q = 4)$, matching the register (the non-symmetric $1 + q + q^2$ vanishes at $q = 3$ instead). Cross-links: the colour-measure question (Q6) and the fidelity chart $\\hat R_k$ of front F10h.",
    },
  ],
});
