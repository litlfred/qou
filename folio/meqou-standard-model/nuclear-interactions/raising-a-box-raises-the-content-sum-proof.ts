import { proof } from "../../schema/builders";

export default proof({
  label: "prf:raising-a-box-raises-the-content-sum",
  of: "prop:raising-a-box-raises-the-content-sum",
  title: "Proof: Moving a box to a higher row increases the sum over the boxes of any increasing function of the content",
  uses: ["prop:raising-a-box-raises-the-content-sum"],
  lean: { ref: "qou:QOU.Nuclear.WignerContentOrdering.energy_lt_boxMove" },
});
