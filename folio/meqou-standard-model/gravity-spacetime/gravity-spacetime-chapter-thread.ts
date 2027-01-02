import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:gravity-spacetime-chapter-thread",
  title: "The thread of this chapter",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): noted coupled Koszul ker(eps_0) = 0 colourless-Higgs obstruction and d = 4 lock (#21825) while keeping Newton's constant G_N (F26) and Lambda_CC honestly open (fake_retirements = 0).",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-9 integration of PR #21979 (QOU.Gravity.ChristodoulouGWMemoryAndBMSFluxBalanceBridge; " +
        "witness christodoulou-gw-memory-and-bms-flux-balance.witness.json): exact Funk-Hecke S^2 " +
        "(1/24 vs 1/96 transparency), oscillatory-vs-memory inclination complementarity, GW170817 " +
        "8.01% suppression, LISA SNR > 100, and NANOGrav BWM horizon; F26 (G_N) remains explicitly open.",
    },
  ],
});
