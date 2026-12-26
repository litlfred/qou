import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mu-tau-reflection-from-conjugation",
  of: "prop:mu-tau-reflection-from-conjugation",
  title: "Proof of if the charged-lepton operator is real and a neutrino column is real, conjugation carries the mu row to the tau row and their moduli agree",
  lean: { ref: "qou:QOU.StandardModel.MuTauReflection.conj_eigenvector" },
  uses: ["prop:mu-tau-reflection-from-conjugation"],
});
