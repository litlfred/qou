import { remark } from "../../schema/builders";

export default remark({
  label: "rem:trace-ratio-observable-argument",
  renamedFrom: ["prf:trace-ratio-observable"],
  interprets: "conj:trace-ratio-observable",
  title: "Why the observable is a ratio of Markov-traced generator volumes",
  uses: ["conj:trace-ratio-observable", "thm:markov-trace-factorization"],
  lean: {
    ref: "qou:QOU.Archimedean.trace_ratio_observable_of_local",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-14", body: "Was prf:trace-ratio-observable. The statement it argued for is now conj:trace-ratio-observable (owner card 2026-12-14); the cancellation of the factors i > p is exact and proved in Lean, the identification with the matrix element is not." },
  ],
});
