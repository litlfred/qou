import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twist-charge-anomaly-unique",
  of: "prop:twist-charge-anomaly-unique",
  title: "Proof that under the twist reading anomaly freedom is an untwisted neutrino plus neutral hydrogen",
  uses: ["prop:twist-charge-anomaly-unique"],
  lean: { ref: "qou:QOU.StandardModel.TwistChargeAnomalyReduction.anomalyFree_doublet_iff" },
});
