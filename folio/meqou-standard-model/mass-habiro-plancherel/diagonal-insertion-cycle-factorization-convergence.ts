import { remark } from "../../schema/builders";

export default remark({
  label: "rem:diagonal-insertion-cycle-factorization-convergence",
  title:
    "Cycle-factorized complexity, pairwise-chain ratios, and analytic convergence at $q_0$",
  interprets: "prop:diagonal-insertion-trace-expansion",
  lean: {
    ref: "qou:QOU.MassTheory.chain_over_atom_orders_two_and_three",
    validation: "not_checked",
  },
  uses: [
    "rem:categorical-trace-is-the-markov-trace",
    "prop:diagonal-insertion-trace-expansion",
  ],
  cites: ["jones1987", "wenzl1988"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/probes/interleaved_c2_c3_and_a5_a6_insertion_probe.py",
    witness:
      "computations/probes/interleaved-c2-c3-and-a5-a6-insertion-probe.witness.json",
    status: "verified",
  },
  tags: [
    "diagonal-insertion",
    "cycle-factorization",
    "convergence",
    "pade-approximant",
    "pairwise-chain",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Documents the O(4^k binom(L, <= k)) cycle-factorized algorithm in `computations/diagonal_insertion_trace_engine.py`, the exact signed chain-over-atom ratios across orders 1..3 (`QOU.MassTheory.chain_over_atom_orders_two_and_three`), and the 95-dps / 80-dps-output convergence and diagonal Pade profile at q_0 (bean qou-qqm4).",
    },
  ],
});
