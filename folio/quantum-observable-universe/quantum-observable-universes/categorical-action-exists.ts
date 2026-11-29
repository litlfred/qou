import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalAction.exists proves only the case $\\Phi = \\mathrm{id}_A$, where the action is $\\mathrm{coev}_A$, swap, $\\mathrm{ev}_A$ composed; the identification $\\mathfrak{S}_\\Phi = \\mathrm{tr}(\\Phi)$ for a general endomorphism is not formalised." },
  ],
  label: "prop:categorical-action-exists",
  title: "Existence of the categorical action",
  lean: { ref: "qou:QOU.CategoricalAction.exists",
    validation: "not_checked",
  },
  uses: ["def:categorical-action"],
  proofs: ["prf:categorical-action-exists"],
  tags: ["existence", "categorical-action"],
});
