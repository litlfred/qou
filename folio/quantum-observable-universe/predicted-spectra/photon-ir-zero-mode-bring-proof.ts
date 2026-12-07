import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-ir-zero-mode-bring",
  title:
    "Proof of the photon IR zero-mode on Bring's surface: $\\delta(1/\\alpha_{EM})_{\\mathrm{IR}} = b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  uses: [
    "prop:photon-ir-zero-mode-bring",
    "def:brings-surface",
    "conj:archimedean-functor-uniqueness",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq",
    validation: "not_checked",
  },
});
