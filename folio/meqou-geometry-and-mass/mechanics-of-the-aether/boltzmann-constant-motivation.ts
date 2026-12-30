import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:boltzmann-constant",
  label: "rem:boltzmann-constant-motivation",
  title: "Units with the Boltzmann constant equal to one",
  tags: ["boltzmann-constant", "statistical-mechanics", "interpretation"],
  uses: ["def:boltzmann-constant", "def:quantum-temperature"],
});
