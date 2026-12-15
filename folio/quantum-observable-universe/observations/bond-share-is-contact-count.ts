import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional "contact-dependent budget" row of the accuracy scorecard
 * (owner card 2026-12-05 09:41Z route A; wired as Conditional on the owner's tap 09:52Z).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:bond-share-is-contact-count",
  title: "A nuclear bond keeps the bulk share at every contact (contact-dependent bond budget)",
  lean: { ref: "qou:QOU.Nuclear.ContactDependentBudgetConjecture.BondShareIsContactCount" },
  uses: ["conj:three-strand-port-cap", "conj:bond-uses-one-fundamental-port"],
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `BondShareIsContactCount` and theorems `totalShare_bulk`, `totalShare_lt_budget`, `totalShare_strictMono` in [`ContactDependentBudgetConjecture.lean`](../lean/QOU/Nuclear/ContactDependentBudgetConjecture.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-iqgk: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
