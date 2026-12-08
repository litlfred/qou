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
  tags: ["binding", "port-cap", "colour-ports"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-kmz2: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
