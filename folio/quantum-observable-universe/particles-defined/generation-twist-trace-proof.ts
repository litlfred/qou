import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-twist-trace",
  title: "Proof of the generation-twist trace recurrence",
  of: "prop:generation-twist-trace",
  uses: ["prop:generation-twist-trace"],
  lean: { ref: "qou:QOU.MassTheory.GenerationTwistTrace.trace_step" },
});
