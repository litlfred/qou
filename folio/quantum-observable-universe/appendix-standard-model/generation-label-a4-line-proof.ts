import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-label-a4-line",
  of: "prop:generation-label-a4-line",
  title: "Proof of if the Prym class of Bring's curve is S4-invariant up to sign, it lies on the A4 line",
  lean: { ref: "qou:QOU.StandardModel.GenerationLabelConditional.s4SignInvariant_nonzero_coeff" },
  uses: ["prop:generation-label-a4-line"],
});
