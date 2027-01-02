import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the PROPOSED (not wired) conditional row binding_pauli_ladder_one_cell_edge_share.
 * Axiomatised as a content-bearing Lean class with no instance (QOU.Core, generic field of characteristic zero).
 */
export default definition({
  label: "def:one-cell-edge-share-rule",
  renamedFrom: ["conj:one-cell-edge-share-rule"],
  title: "One-cell-edge share rule",
  lean: { ref: "qou:QOU.Core.OneCellEdgeShareRule" },
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner ruling of 2027-01-01 (\"A Yes, one rule (Recommended)\": a choice becomes a definition). No number changed; the accuracy row was already Selected. What the trace of the closed tetrahedron says about the rule is prop:edge-share-closed-tetrahedron. Audit: docs/audits/2027-01-01-edge-share-rules-and-mode-unit.md." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `OneCellEdgeShareRule` with the theorems `share_eq_ite`, `share_unique`, `jump_mul`, `zD_eq_half_iff`, `share_at_q_one` in [`OneCellEdgeShareRule.lean`](../../quantum-observable-universe/lean/QOU/Core/OneCellEdgeShareRule.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-5mph: settled as a choice on 2027-01-01.",
    },
  ],
});
