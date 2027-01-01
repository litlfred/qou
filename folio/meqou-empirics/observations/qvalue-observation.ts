import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qvalue-observation",
  title:
    "$\\beta^-$ $Q$-values from the binding difference vs experiment",
  interprets: "meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta",
  tags: [
    "q-value",
    "beta-decay",
    "observation",
    "binding-difference",
    "ame2020",
  ],
  uses: [
    "meqou-standard-model:thm:lipkin-nogami-shared-core-qbeta-qalpha",
    "meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta",
    "meqou-standard-model:cor:spectral-decomposition-qvalue",
    "rem:mass-comparison-table",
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
      body:
        "Scored on the binding difference Q = B(dau) - B(par) + m_n - m_p - m_e (owner card 2026-12-26, 'Score Q from binding'). " +
        "The skein route this replaces (Q_bare times a shell factor) is in fsh-guts at retired-blocks/qbeta-skein-route/2026-12-26/ (2f7609af29); " +
        "its failure is measured in computations/probes/qvalue_skein_flatness/ (PR 19976: Spearman rho = -0.375 against AME2020 Q over 1018 decays). Bean qou-t0fc.",
    },
  ],
});
