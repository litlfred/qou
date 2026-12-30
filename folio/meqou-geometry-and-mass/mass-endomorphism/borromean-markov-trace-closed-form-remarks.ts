import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:borromean-markov-trace-closed-form",
  label: "rem:borromean-markov-trace-closed-form-remarks",
  title: "Checks on the Borromean Markov-trace closed form",
  lean: { ref: "qou:QOU.BraidKnot.BorromeanTrace.borromean_trace_every_item" },
  uses: ["prop:borromean-markov-trace-closed-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elwz. Lean: BraidKnotOctonion/BorromeanTraceExpansion.lean. The expansion is in formal power series in h over a ring in which 2 is invertible. The general argument for the vanishing of the h^2 term also needs that the weights have no linear term in h; the page now lists this condition." },
  ],
});
