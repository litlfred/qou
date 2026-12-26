import { proof } from "../../schema/builders";

export default proof({
  label: "prf:anomaly-free-neutral-forces-hypercharge",
  of: "prop:anomaly-free-neutral-forces-hypercharge",
  title: "Proof that anomaly freedom and one neutral lepton force the hypercharges",
  uses: ["prop:anomaly-free-neutral-forces-hypercharge"],
  lean: { ref: "qou:QOU.StandardModel.AnomalyFreeHypercharge.anomalyFree_iff" },
});
