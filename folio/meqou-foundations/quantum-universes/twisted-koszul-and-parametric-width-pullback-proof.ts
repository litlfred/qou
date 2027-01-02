import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-koszul-and-parametric-width-pullback",
  of: "thm:twisted-koszul-and-parametric-width-pullback",
  title:
    "Proof via inverse-sum expansion, commutator right-cancellation, and parametric square completion",
  uses: ["thm:twisted-koszul-and-parametric-width-pullback"],
  lean: {
    ref: "qou:QOU.Core.GenericBSMDeformationAndPhotonKoszulBridge.photon_twisted_koszul_and_generic_bsm_package",
  },
});
