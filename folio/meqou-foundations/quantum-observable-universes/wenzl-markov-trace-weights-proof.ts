import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-markov-trace-weights",
  renamedFrom: ["prf:y-lambda-closed-form-wenzl-bridge"],
  of: "prop:wenzl-markov-trace-weights",
  title: "Proof of closed form for Jones--Markov $y_\\lambda$ via Wenzl Schur-element bridge",
  uses: ["prop:wenzl-markov-trace-weights", "prop:hoefsmit-seminormal-form"],
  lean: { ref: "qou:QOU.MassTheory.MarkovTraceClosedForm.markov_coefficient_iff" },
});
