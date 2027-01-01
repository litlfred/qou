import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:brings-surface-chapter-thread",
  title: "The thread of this chapter",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added Unified Koszul-Hecke reading linking Bring's complete intersection to QOU.GrobnerShirshov.AnickKoszulUnification (#21838), QOU.Core.GenericAetherHilbertSeriesAndBringThetaFactorizationBridge (#21841), QOU.StandardModel.ThetaFunctionFlavorAndBringModularBridge (#21822), and QOU.GrobnerShirshov.Vol23KoszulApplicationCorollaries.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 Vol 2 synthesis of PR #21969 (QOU.StandardModel.OpenFTableBridgesAlgebraicClosureAndObstructions; " +
        "witness open-ftable-bridges-algebraic-closure-and-obstructions.witness.json): conceptual " +
        "15-orbit S_5 x Z_2 x C_L proof of F48 in 16D Cl(W_4, 4G) over [CommRing R] (57.5x dominance " +
        "over L = 8 flip +75/256) and F1-F49 master algebraic obstruction ledger (strictly particle-free).",
    },
  ],
});
