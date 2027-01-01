import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exchange-from-trace-action",
  title: "Exchange in a trace action: one factor for like pairs means equal weights",
  lean: { ref: "qou:QOU.StandardModel.ExchangeFromTraceAction.exchange_from_trace_action", validation: "not_checked" },
  uses: ["meqou-foundations:prop:weighted-trace-action-exchange", "prop:strand-order-coupling-ratio"],
  cites: ["chamseddine-connes-1997"],
  tags: ["electroweak", "weinberg-angle", "unification"],
});
