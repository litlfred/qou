import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.CategoricalActionExists.categorical_action_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-15", body: "Basis-free (bean qou-c3k0, owner card 2026-12-15 \"Strengthen seven weak Lean proofs\"): the statement takes $M$ finitely generated free and defines $\\mathrm{coev}_M$ as the element sent to $\\mathrm{id}_M$ by $m \\otimes f \\mapsto f(\\cdot)\\,m$; QOU.CategoricalActionExists.categorical_action_exists proves the composite is the trace with no basis, and coev_eq_sum_basis gives the basis formula for every finite basis. Old wording in fsh-guts superseded-wording/2026-12-15-categorical-action-basis-free." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: the Lean theorem QOU.CategoricalActionExists.categorical_action_exists now proves that ev ∘ swap ∘ (Φ ⊗ id) ∘ coev equals the trace of Φ for every Φ on a finite free module.) The Lean declaration CategoricalAction.exists proves only the case $\\Phi = \\mathrm{id}_A$, where the action is $\\mathrm{coev}_A$, swap, $\\mathrm{ev}_A$ composed; the identification $\\mathfrak{S}_\\Phi = \\mathrm{tr}(\\Phi)$ for a general endomorphism is not formalised." },
  ],
  label: "prop:categorical-action-exists",
  title: "Existence of the categorical action",
  lean: { ref: "qou:QOU.CategoricalActionExists.categorical_action_every_item",
    validation: "not_checked",
  },
  uses: ["def:categorical-action"],
  proofs: ["prf:categorical-action-exists"],
  tags: ["existence", "categorical-action"],
});
