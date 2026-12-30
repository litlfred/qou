import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-canonical-action-scale",
  title: "The canonical action and the scale of the Frobenius form",
  lean: { ref: "qou:QOU.CanonicalAction.action_scale_every_item", validation: "leanok" },
  uses: ["prop:qou-canonical-action", "sec:categorical-action-notation"],
  proofs: ["prf:qou-canonical-action-scale"],
  renamedFrom: ["conj:qou-canonical-action-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.CanonicalAction.action_scale_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Replaces the uniqueness conjecture `conj:qou-canonical-action-unique`, which fails as stated: rescaling $\\int_A$ leaves $\\mathrm{tr}(\\mathcal{D}_\\nabla^2)$ fixed. The old block is in fsh-guts. Lean: `QOU.CanonicalAction.proportional_iff` (the condition), `not_proportional` and `not_unique_up_to_scalar` (the example over $\\mathbb{Z}$). Bean qou-gucy.",
    },
  ],
  tags: ["action", "canonical", "uniqueness", "normalisation"],
});
