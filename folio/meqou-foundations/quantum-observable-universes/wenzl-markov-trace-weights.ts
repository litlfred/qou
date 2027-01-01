import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-markov-trace-weights",
  title: "Closed form for Jones--Markov trace weights $y_\\lambda$ via Wenzl Schur elements",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTraceClosedForm.markov_coefficient_iff",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
  proofs: ["prf:wenzl-markov-trace-weights"],
  cites: ["wenzl1988", "orellana1998", "chlouveraki2016"],
  tags: ["markov-trace", "schur-element", "wenzl", "closed-form", "ring-first"],
});
