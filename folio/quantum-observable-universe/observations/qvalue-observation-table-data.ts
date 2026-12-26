import { table } from "../../schema/builders";
export default table({
  label: "tbl:qvalue-observation-table-data",
  title: "$\\beta^-$ $Q$-values from the three-dimensional binding difference against AME2020",
  uses: ["rem:qvalue-observation"],
  tags: ["extracted-table"],
  computation: { engine: "mpmath", script: "computations/probes/composite_beta_halflives_and_benchmark_qbeta_probe.py", witness: "computations/probes/composite-beta-halflives-and-benchmark-qbeta-probe.witness.json", status: "verified" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "Rows read from the composite-beta probe witness, the same values ACCURACY.md Table 3.4a scores (owner card 2026-12-26, 'Score Q from binding'). " +
        "The skein Q_bare / shell-factor table this replaces is in fsh-guts at retired-blocks/qbeta-skein-route/2026-12-26/observations/ (2f7609af29). Bean qou-t0fc.",
    },
  ],
});
