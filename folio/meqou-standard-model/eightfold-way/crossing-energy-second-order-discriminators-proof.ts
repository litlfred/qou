import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-energy-second-order-discriminators",
  of: "prop:crossing-energy-second-order-discriminators",
  title: "Proof of the strange-rung second-order discriminators",
  uses: ["prop:crossing-energy-second-order-discriminators"],
  lean: { ref: "qou:QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb_two_step_second_diff" },
});
