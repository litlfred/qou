import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional "contact-dependent budget" row of the accuracy scorecard
 * (owner card 2026-12-05 09:41Z route A; wired as Conditional on the owner's tap 09:52Z).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:bond-share-is-contact-count",
  renamedFrom: ["conj:bond-share-is-contact-count"],
  title: "A nuclear bond keeps the bulk share at every contact (contact-dependent bond budget)",
  lean: { ref: "qou:QOU.Nuclear.ContactDependentBudgetConjecture.BondShareIsContactCount" },
  uses: ["meqou-standard-model:conj:three-strand-port-cap", "meqou-standard-model:prop:bond-share-closed-strands", "meqou-standard-model:prop:bond-share-largest-group"],
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation and has no instance on the production evaluator. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `BondShareIsContactCount` and theorems `totalShare_bulk`, `totalShare_lt_budget`, `totalShare_strictMono` in [`ContactDependentBudgetConjecture.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/ContactDependentBudgetConjecture.lean)." },
    { kind: "status", date: "2026-12-25", body: "Owner card 2026-12-25 \"Retire to fsh-guts\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMUzUiEm1QJodRkisvQyoSZY): the W6 backup block and its Lean class moved to fsh-guts (retired-blocks/2026-12-25-w6-one-port); this block no longer cites it. The share 1/2 stays a named choice (a six-port budget over twelve contacts); no number moves." },
    { kind: "status", date: "2026-12-15", body: "Restated by owner card tap 17:11:06Z (thread \"Prove or restate the bond-share conjecture\"), option \"Split: proved + W6 choice\": the trace part is proved in `prop:bond-factor-tree-vs-cycle`; the share 1/2 is a named choice conditional on W6; the clash with P1+P2 is proved in `QOU/Nuclear/PortBudgetClash.lean` (`half_share_forces_budget_six`). The Lean class is satisfied by any constant function (`bondShareIsContactCount_const`), so it ties nothing to the model; no number moves." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-iqgk: what proves, refutes or supersedes this conjecture.",
    },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:43:24Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM2FAhwwGx8bUpehhKPfvTBn), option \"Also rewrite the bond-share page\". The named choice is now that a bond is read on a closed tetrahedron, from which the share 1/2 follows by `prop:bond-share-closed-strands`; a bond in no tetrahedron stays a second choice. No number changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/bond-share-2027-01-01/`." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:34:24Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVQz5Ldj6pRHVf7eFDPnFi3), option \"Yes, and rewrite the page\" on \"Open a math PR that replaces two bond-share choices by one rule?\". The two named choices of 2027-01-01 (a closed tetrahedron; 1/2 also outside a tetrahedron) are replaced by one: a bond is read on its largest group (`prop:bond-share-largest-group`). The deuteron bond is the only exception in the scored placement. No number changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/bond-share-2027-01-02/`." },
  ],
});
