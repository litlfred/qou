import { example } from "../../schema/builders";

export default example({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "**Comparison is prose, Lean states only the model part (owner card 2026-12-26, \"Clean all, keep comparisons as prose\").** The Lean that held the measured half-lives, the predicted half-lives as typed decimals and the ratio bounds (`all_six_agree`, `all_six_corrected_agree`) is retired to fsh-guts retired-lean/q0-windows-main-2026-12-26/. The Lean reference is now `sensitivity_large`, the exact threshold for the sensitivity quoted in item 4.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "**Closed forms in q (owner card 2026-12-11).** `E_cross q = (q − q⁻¹)/2` and `sensitivity q = (q²−1)/(q²+1) + 5(q²+1)/(q²−1)` replace the decimals 0.10452 and 48.2 (now prose). `sensitivity_large` proves 40 < sensitivity q for 1 < q, q² < 9/7, an exact threshold. Old copies in fsh-guts retired-lean/q0-measured-comparisons-2026-12-11/.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "status", date: "2026-09-04", body: "§$T_{3,5}$ weak vertex corrected. It read $\\mathcal{W}(q_0) \\approx 0.7036$ (\"computed exactly\") and \"the vertex ratio yields an 11 % reduction in transition amplitude\". Neither Markov-trace convention reproduces 0.7036 (convention D 1.1875, excised convention C 0.9063); the figure is reproduced (0.70355) by the live `hecke_division` engine's former trace rule — the Markov rotation applied without the Hecke relation, i.e. $\\sum_w c_w z^{|w|}$ over the reduced word — evaluated at the excised convention-C parameter $z_C$; the same rule at $z_D$ gave the 0.9684 that `t35-weak-vertex.witness.json` carried from 2026-08-29. Engine fixed and provenance identified 2026-09-05, bean `qou-ix74` (an earlier note here attributed the figure to the deprecated `t35-full-calculation.py`; that was wrong). Replaced by the derived closed form (Lean `QOU.Braiding.WeakVertexT35.weakVertexTrace_eq`, witness `weak-vertex-t35-trace`, bean `qou-egvf`); the amplitude-reduction sentence is withdrawn, as nothing in the corpus derives an amplitude ratio from $\\mathcal{W}$. The tables in this block use the single-crossing approximation and were not affected. Bean `qou-4x7c`." },
  ],
  label: "ex:hadron-half-life-verification",
  title: "Half-life predictions for selected beta emitters",
  tags: [
    "half-life",
    "beta-decay",
    "verification",
    "numerical",
    "tritium",
    "cobalt-60",
    "carbon-14",
  ],
  lean: { ref: "qou:QOU.Archimedean.HalfLifeVerification.sensitivity_large",
    validation: "not_checked",
  },
  uses: ["rem:hadron-half-life-regimes", "rem:n-v-leading-order-derivation", "def:deuteron-counit-skein-binding", "rem:qvalue-observation", "meqou-standard-model:def:beta-decay-skein"],
  computation: {
    engine: "python",
    script: "computations/t35-weak-vertex.py",
    witness: "computations/t35-weak-vertex.witness.json",
    status: "experimental",
  },
});
