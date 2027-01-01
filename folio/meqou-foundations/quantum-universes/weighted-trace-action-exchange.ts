import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weighted-trace-action-exchange",
  renamedFrom: ["prop:exchange-from-trace-action"],
  title: "Quadratic exchange in a weighted trace action: equal channel exponents force equal block weights",
  lean: {
    ref: "qou:QOU.StandardModel.ExchangeFromTraceAction.exchange_from_trace_action",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:weighted-trace-action-exchange"],
  cites: ["chamseddine-connes-1997"],
  tags: ["trace-action", "split-bundle", "levi-grading", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex C (`prop:exchange-from-trace-action`) under bean `qou-axp1` Tranche A5a (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"not_checked\"` preserved from source.",
    },
  ],
});
