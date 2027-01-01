import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_turnback_bulk_share (owner card 2026-12-13, PR 14142).
 * Axiomatised as a content-bearing Lean class with no instance (generic ordered commutative ring).
 */
export default conjecture({
  label: "conj:closed-edge-carries-turnback",
  title: "A closed edge carries the turnback",
  lean: { ref: "qou:QOU.Nuclear.TurnbackTraceShare.ClosedEdgeCarriesTurnback" },
  uses: ["meqou-standard-model:conj:one-cell-edge-share-rule"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body: "Tracked by bean qou-rnv9: what proves, refutes or supersedes this conjecture. Audit `docs/audits/2026-12-13-bulk-share-turnback-trace.md`, PR 14142.",
    },
  ],
});
