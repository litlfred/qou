import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional min-rule binding row (owner card 2026-12-04, "Add it as a
 * Conditional row"; KG rule req:math-sci-discipline#conditional-admission). Axiomatised as a
 * content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:per-nucleon-port-budget",
  title: "Per-nucleon port budget of the binding network",
  lean: { ref: "qou:QOU.Nuclear.NuclearBindingConjectures.PerNucleonPortBudget" },
  uses: ["prop:min-rule-largest-local-budget"],
  tags: ["binding", "port-cap", "colour-ports"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04, \"Add it as a Conditional row\")\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): prop:ckm-web-port-cap-and-mode-sum" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`PerNucleonPortBudget.budget`) | (`min_rule_maximal`) | Lean: class `PerNucleonPortBudget` and theorems `PerNucleonPortBudget.budget`, `min_rule_budget`, `min_rule_maximal` in [`NuclearBindingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NuclearBindingConjectures.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-kmz2: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
