import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-split-one-or-two-scales",
  of: "prop:nucleon-split-one-or-two-scales",
  title: "Proof: With one energy scale the ratio of the flavour and the electromagnetic part of the split is fixed; with a separate length it is not",
  uses: ["prop:nucleon-split-one-or-two-scales"],
  lean: { ref: "qou:QOU.Nuclear.NucleonSplitTwoScale.ratio_sq_two_scale" },
});
