import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-mixing-bidoublet",
  title: "$W$ and $Z$ masses on the Higgs bidoublet, for every $q$",
  lean: { ref: "qou:QOU.StandardModel.WeakMixingBidoublet.weak_mixing_bidoublet", validation: "not_checked" },
  uses: ["meqou-standard-model:prop:weak-triplet-vertex", "meqou-standard-model:def:higgs-bidoublet-vacuum"],
  tags: ["electroweak", "weinberg-angle", "custodial", "w-boson", "z-boson", "hypercharge"],
});
