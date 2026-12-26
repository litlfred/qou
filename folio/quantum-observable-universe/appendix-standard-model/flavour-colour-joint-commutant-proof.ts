import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavour-colour-joint-commutant",
  of: "prop:flavour-colour-joint-commutant",
  title: "Proof of the joint commutant of gl2 on the flavour pair and gl3 on the colour pair lies in the span of the four products of identity and crossing",
  lean: { ref: "qou:QOU.StandardModel.GaugeCommutantOperatorTensor.joint_commutant_op" },
  uses: ["prop:flavour-colour-joint-commutant"],
});
