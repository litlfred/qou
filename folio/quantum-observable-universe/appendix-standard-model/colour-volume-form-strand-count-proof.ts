import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-volume-form-strand-count",
  of: "prop:colour-volume-form-strand-count",
  title: "Proof of the volume-form degrees fix the strand count: the rank of W, the count 5 and the least anomaly-free chiral count are one datum",
  lean: { ref: "qou:QOU.StandardModel.ColourVolumeFormStrandCount.count_of_volume_forms" },
  uses: ["prop:colour-volume-form-strand-count"],
});
