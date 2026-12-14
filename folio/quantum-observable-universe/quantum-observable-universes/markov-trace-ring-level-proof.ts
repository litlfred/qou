import { proof } from "../../schema/builders";

export default proof({
  of: "thm:markov-trace-ring-level",
  label: "prf:markov-trace-ring-level",
  lean: {
    ref: "qou:HeckeTemperleyLieb.MarkovTraceRingLevel.markov_trace_ring_level",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
});
