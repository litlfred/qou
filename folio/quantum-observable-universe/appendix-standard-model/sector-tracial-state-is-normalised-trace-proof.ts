import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sector-tracial-state-is-normalised-trace",
  of: "prop:sector-tracial-state-is-normalised-trace",
  title: "Proof of a tracial functional on a matrix algebra is a multiple of the trace, so a tracial state is the trace divided by the number of states",
  lean: { ref: "qou:QOU.StandardModel.SectorTracialStateUniqueness.eq_smul_trace" },
  uses: ["prop:sector-tracial-state-is-normalised-trace"],
});
