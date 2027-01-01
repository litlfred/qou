import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dp-exponential-and-logarithm",
  renamedFrom: ["thm:divided-power-exp-log"],
  title: "Divided-power exponential and logarithm over a commutative ring without inverting factorials",
  lean: { ref: "qou:QOU.AppendixSurreals.DividedPowerExpLog.divided_power_exp_log", validation: "leanok" },
  proofs: ["prf:dp-exponential-and-logarithm"],
  uses: [],
  cites: ["berthelot1974"],
  tags: ["commutative-ring", "divided-powers", "constructivist", "jackson-chart"],
});
