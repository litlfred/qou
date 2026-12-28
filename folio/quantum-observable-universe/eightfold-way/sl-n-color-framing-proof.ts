import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sl-n-color-framing",
  title: "Proof of the $\\mathrm{SU}(N)$ framing",
  lean: { ref: "qou:QOU.Braiding.SlNFraming.slN_framing_every_item" },
  uses: ["prop:sl-n-color-framing"],
});
