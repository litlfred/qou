import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: the Lean theorem QOU.CategoricalActionExists.categorical_action_exists now proves that ev ∘ swap ∘ (Φ ⊗ id) ∘ coev equals the trace of Φ for every Φ on a finite free module.) The Lean declaration CategoricalAction.exists proves only the case $\\Phi = \\mathrm{id}_A$, where the action is $\\mathrm{coev}_A$, swap, $\\mathrm{ev}_A$ composed; the identification $\\mathfrak{S}_\\Phi = \\mathrm{tr}(\\Phi)$ for a general endomorphism is not formalised." },
  ],
  label: "prop:categorical-action-exists",
  title: "Existence of the categorical action",
  lean: { ref: "qou:QOU.CategoricalActionExists.categorical_action_exists",
    validation: "not_checked",
  },
  uses: ["def:categorical-action"],
  proofs: ["prf:categorical-action-exists"],
  tags: ["existence", "categorical-action"],
});
