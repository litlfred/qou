import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t1-pairing-qbeta-shifts",
  of: "prop:t1-pairing-qbeta-shifts",
  title: "Proof of the beta-minus shifts from the like-pair pairing term",
  uses: ["prop:t1-pairing-qbeta-shifts", "def:t1-interface-pairing"],
  lean: {
    ref: "qou:QOU.Nuclear.T1InterfacePairing.qbeta_shift_package",
    validation: "leanok",
  },
});
