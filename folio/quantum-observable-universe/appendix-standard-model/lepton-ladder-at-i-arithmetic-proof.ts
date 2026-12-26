import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-ladder-at-i-arithmetic",
  of: "prop:lepton-ladder-at-i-arithmetic",
  title: "Proof of at a square root of -1 the reduced two-strand ring masses of the electron, muon and tau words form an arithmetic ladder",
  lean: { ref: "qou:QOU.StandardModel.T26.LeptonMassAtI.reduced_eq_two_sub_trace_tau6" },
  uses: ["prop:lepton-ladder-at-i-arithmetic"],
});
