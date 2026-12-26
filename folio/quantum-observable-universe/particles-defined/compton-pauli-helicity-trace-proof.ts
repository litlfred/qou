import { proof } from "../../schema/builders";

export default proof({
  label: "prf:compton-pauli-helicity-trace",
  of: "prop:compton-pauli-helicity-trace",
  title: "Proof of the polarised Compton trace with a Pauli vertex, linear in the anomalous moment, is an explicit polynomial times the trace of one in every algebra with the Clifford relations",
  lean: { ref: "qou:QOU.StandardModel.ComptonHelicityTrace.ward_A0" },
  uses: ["prop:compton-pauli-helicity-trace"],
});
