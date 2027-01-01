import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weighted-trace-action-exchange",
  title: "Quadratic exchange in a weighted trace action: equal channel exponents force equal block weights",
  lean: {
    ref: "qou:QOU.StandardModel.ExchangeFromTraceAction.exchange_from_trace_action",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:weighted-trace-action-exchange"],
  cites: ["chamseddine-connes-1997"],
  tags: ["trace-action", "split-bundle", "levi-grading", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:exchange-from-trace-action`) under bean `qou-axp1` Tranche A5a; particle-free `[CommRing R]` / strictly ordered ring statement backed directly by `QOU.StandardModel.ExchangeFromTraceAction.exchange_from_trace_action`.",
    },
  ],
});
