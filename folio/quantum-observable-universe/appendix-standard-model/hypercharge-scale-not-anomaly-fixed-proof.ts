import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hypercharge-scale-not-anomaly-fixed",
  of: "prop:hypercharge-scale-not-anomaly-fixed",
  title: "Proof that anomaly freedom does not fix the hypercharge scale",
  uses: ["prop:hypercharge-scale-not-anomaly-fixed"],
  lean: { ref: "qou:QOU.StandardModel.HyperchargeScaleNotAnomalyFixed.neutral_lepton_not_scale_invariant" },
});
