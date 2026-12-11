import { proof } from "../../schema/builders";

export default proof({
  of: "thm:markov-trace-ring-level-unique",
  label: "prf:markov-trace-ring-level-unique",
  lean: {
    ref: "qou:HeckeTemperleyLieb.MarkovTraceUniqueness.markov_trace_ring_level_uniqueness",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level-unique", "thm:markov-trace-ring-level"],
});
