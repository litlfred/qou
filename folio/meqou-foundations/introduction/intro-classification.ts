import { introduction } from "../../schema/builders";

// Classification block inside For physicists (owner card 2026-12-01, A1;
// originally #10666 Phase 1). Status and link tables only: every fact is stated
// in the block it links to (owner #10637), and every conditional row links its
// premise (owner #10648).
export default introduction({
  label: "sec:introduction-classification",
  title: "Classification",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Rank two of the transcription functor is derived given named choice N46 (conj:fibre-polynomial-growth), item 3 of prop:transcription-fibre-rank-two; unitarity of the fibre is not what fixes the rank. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R1." },
    { kind: "status", date: "2026-12-01", body: "Phase 1 of the classification reframe (owner #10666), front F12 (epic qou-mfx2). Sources, not restated here: F20 trace classification docs/audits/2026-12-01-mtower-f12n-trace-classification.md (#10667; Lean computations/probes/mtower/f12n_trace_classification.lean); F19 downstream table docs/audits/2026-12-01-mass-states-downstream.md (#10650; Lean QOU/MassTheory/MTower/MassStatesDownstream.lean); F12k/F12m memos docs/audits/2026-12-01-mtower-f12k-k0-states.md, docs/audits/2026-12-01-mtower-f12m-upstream-states.md; F19 [2]/2 result #10677 (draft). Owner rulings 2026-12-01: rank τ(V₁) = 2 derived from unitarity + BDV; premise C derived given P+ (F18d #10673), orientation x ↔ 1/x the one named choice there; v_weak \"Sharper wording (Rec.)\"; Koide Conditional on the single premise \"generation weight after τ\"; τ stays the T(2,6) link class (F18e). Open ⁴He binding (F14, relayed 2026-12-01): the corpus-derived indefinite knot-pair glue gives ⁴He/²H ≤ 6.95 (F14d #10700, computations/probes/mtower/briefs/f14d_indefinite_glue_register.md, f14d_indefinite_glue.lean); best derived so far q-6j faces 10.61 (F15f #10692); AME 12.72; F14c removed modes negative (#10675); audit row docs/audits/2026-11-30-mtower-open-questions.md (#10707)." },
    { kind: "status", date: "2026-12-01", body: "Koide row updated from named choice to forced (`prop:koide-fibre-generation-weight`, retiring N14) under Ruling D + owner Q1-B + Canonical Mathematical Object ruling (`QOU/StandardModel/KoideQVersion.lean`)." },
  ],
  uses: ["conj:fibre-polynomial-growth"],
});
