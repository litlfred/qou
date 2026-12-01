import { introduction } from "../../schema/builders";

// §0.1 Classification (owner, 2026-12-01, #10666: "Phased reframe (Rec.)"; outline card
// "Approve, (c) = pointer (Rec.)"; register card "Add register (Rec.)"). Status and link tables
// only: every fact is stated in the block it links to (owner #10637), every conditional row links
// its premise (owner #10648), and this opening block may forward-reference (owner #10647).
export default introduction({
  label: "sec:introduction-classification",
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Phase 1 of the classification reframe (owner #10666), front F12 (epic qou-mfx2). Sources, not restated here: F20 trace classification docs/audits/2026-12-01-mtower-f12n-trace-classification.md (#10667; Lean computations/probes/mtower/f12n_trace_classification.lean); F19 downstream table docs/audits/2026-12-01-mass-states-downstream.md (#10650; Lean QOU/MassTheory/MTower/MassStatesDownstream.lean); F12k/F12m memos docs/audits/2026-12-01-mtower-f12k-k0-states.md, docs/audits/2026-12-01-mtower-f12m-upstream-states.md; F19 [2]/2 result #10677 (draft). Owner rulings 2026-12-01: rank τ(V₁) = 2 derived from unitarity + BDV; premise C derived given P+ (F18d #10673), orientation x ↔ 1/x the one named choice there; v_weak \"Sharper wording (Rec.)\"; Koide Conditional on the single premise \"generation weight after τ\"; τ stays the T(2,6) link class (F18e)." },
  ],
});
