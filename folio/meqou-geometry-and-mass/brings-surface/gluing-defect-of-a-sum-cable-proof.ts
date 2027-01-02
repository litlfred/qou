import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-defect-of-a-sum-cable",
  of: "prop:gluing-defect-of-a-sum-cable",
  title: "Proof: The defect of gluing along a sum of channels",
  uses: ["prop:gluing-defect-of-a-sum-cable"],
  lean: { ref: "qou:QOU.MTower.MixedCableTrace.cable_two_mul_defect" },
});
