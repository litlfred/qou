import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twist-weight-full-twist-content",
  of: "prop:twist-weight-full-twist-content",
  title: "Proof of the SU(3) twist exponent is the full-twist eigenvalue on a Hecke block, written through the content sum",
  lean: { ref: "qou:QOU.StandardModel.ColourTwistContentBridge.twistExp3_content" },
  uses: ["prop:twist-weight-full-twist-content"],
});
