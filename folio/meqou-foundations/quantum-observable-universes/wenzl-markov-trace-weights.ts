import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wenzl-markov-trace-weights",
  renamedFrom: ["prop:y-lambda-closed-form-wenzl-bridge"],
  title: "Closed form for Jones--Markov $y_\\lambda$ via Wenzl Schur-element bridge ($Q = q^2$, $z_{\\mathrm{GL}} = q z$)",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTraceClosedForm.markov_coefficient_iff",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
  proofs: ["prf:wenzl-markov-trace-weights"],
  cites: ["wenzl1988", "orellana1998", "chlouveraki2016"],
  tags: [
    "y-lambda",
    "schur-element",
    "wenzl",
    "orellana",
    "convention-bridge",
    "closed-form",
    "q-rational",
    "principal-specialization",
    "ring-first",
  ],
});
