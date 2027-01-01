import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qvalue-derivation-chain",
  title:
    "Q-value derivation chain: $\\beta^-$ $Q$ from the binding difference",
  tags: [
    "q-value",
    "beta-decay",
    "binding-difference",
    "derivation-chain",
    "zero-parameters",
  ],
  interprets: "meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta",
  uses: [
    "meqou-standard-model:thm:lipkin-nogami-shared-core-qbeta-qalpha",
    "meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta",
    "meqou-geometry-and-mass:def:mass-identity",
  ],
  cites: ["ame2020"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/composite_beta_halflives_and_benchmark_qbeta_probe.py",
    witness: "computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Moved to the binding-difference route (owner card 2026-12-26, 'Score Q from binding'). The transfer-matrix skein chain (Q_bare = |log_q(P_dau/P_par)| hbar_q m_e/3 times a shell factor) is in fsh-guts at retired-blocks/qbeta-skein-route/2026-12-26/appendix-mass-binding-algorithms/ (2f7609af29); it is a recorded negative (PR 19976, computations/probes/qvalue_skein_flatness/). Bean qou-t0fc.",
    },
  ],
});
