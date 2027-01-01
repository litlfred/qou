import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_turnback_bulk_share (owner card 2026-12-13, PR 14142).
 * Axiomatised as a content-bearing Lean class with no instance (generic ordered commutative ring).
 */
export default definition({
  label: "def:closed-edge-carries-turnback",
  renamedFrom: ["conj:closed-edge-carries-turnback"],
  title: "A closed edge carries the turnback",
  lean: { ref: "qou:QOU.Nuclear.TurnbackTraceShare.ClosedEdgeCarriesTurnback" },
  uses: ["meqou-standard-model:conj:one-cell-edge-share-rule"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    {
      kind: "status",
      date: "2026-12-13",
      body: "Tracked by bean qou-rnv9: what proves, refutes or supersedes this conjecture. Audit `docs/audits/2026-12-13-bulk-share-turnback-trace.md`, PR 14142.",
    },
  ],
});
