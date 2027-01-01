import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:models-of-qous-chapter-thread",
  title: "The thread of this chapter",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-10 integration of PR #21999 (QOU.StandardModel.GenericQOUPullbackCoupledKoszulAndBSMRankBridge; " +
        "witness generic-qou-pullback-coupled-koszul-bsm.witness.json): generic-rank (r_V, r_W) " +
        "coupled (V, W, W*) Koszul pullback 2 r_V r_W, Chebyshev [r_V]_q confinement-window " +
        "shrinkage (q_crit(7) = 1.184 < q_crit(3) = 1.515 < q_crit(2) = 1.984), anomaly-cancellation " +
        "and N_cal = 3 uniqueness lock (kept strictly particle-free in Vol 1 prose).",
    },
  ],
});
