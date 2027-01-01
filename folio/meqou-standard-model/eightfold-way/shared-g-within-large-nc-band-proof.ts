import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shared-g-within-large-nc-band",
  of: "prop:shared-g-within-large-nc-band",
  title: "Proof of the comparison of the two elements",
  uses: ["prop:shared-g-within-large-nc-band"],
  lean: { ref: "qou:QOU.StandardModel.SpinIsospinTwoElements.two_elements_compared" },
});
