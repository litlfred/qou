import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-fixing-symmetric-group-action",
  of: "prop:trace-fixing-symmetric-group-action",
  title: "Proof: symmetric groups act on $H_n(q)$ and fix the Markov trace",
  uses: ["prop:trace-fixing-symmetric-group-action", "meqou-foundations:prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.Observations.TraceFixingAction.exists_traceFixing_action" },
});
