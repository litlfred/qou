import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:mechanics-of-the-aether-chapter-thread",
  title: "The thread of this chapter",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added particle-free Algebraic and lattice spine citing QOU.GrobnerShirshov.AnickKoszulUnification (#21838), QOU.Core.GenericAetherHilbertSeriesAndBringThetaFactorizationBridge (#21841), and QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge (#21836).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 Vol 2 synthesis of PR #21927 (QOU.StandardModel.N64AndRemainingActiveNTableWave2ClosureBridge; " +
        "witness n64-and-remaining-active-ntable-wave2.witness.json): completes 12/12 active counted " +
        "N-table closures (N64 1D/4D decimation & Reeb weight, N18(3) cocycle defect, N73 quartic " +
        "stability, N48 Barlow FCC centrosymmetry & 2^N - 2 count, N44 continuous free-parameter " +
        "obstruction, and N43 Dirac sum rule U_V > 0.19 M_N), kept strictly particle-free in Vol 2 prose.",
    },
  ],
});
