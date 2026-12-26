import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-number-from-quark-blindness",
  of: "prop:lepton-number-from-quark-blindness",
  title: "Proof that lepton number is forced by quark blindness",
  uses: ["prop:lepton-number-from-quark-blindness"],
  lean: { ref: "qou:QOU.StandardModel.AnomalyLeptonNumber.singlets_eq_generations" },
});
