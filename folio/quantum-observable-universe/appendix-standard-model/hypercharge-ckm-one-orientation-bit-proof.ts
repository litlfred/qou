import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hypercharge-ckm-one-orientation-bit",
  of: "prop:hypercharge-ckm-one-orientation-bit",
  title: "Proof that one orientation bit carries both signs",
  uses: ["prop:hypercharge-ckm-one-orientation-bit"],
  lean: { ref: "qou:QOU.StandardModel.HyperchargeCkmOneOrientationBit.jarlskog_conj_odd" },
});
