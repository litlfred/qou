import { proof } from "../../schema/builders";

export default proof({
  label: "prf:conductor-seven-modular-data",
  of: "prop:conductor-seven-modular-data",
  title: "Proof of the conductor-seven modular relations",
  uses: ["prop:conductor-seven-modular-data"],
  lean: { ref: "qou:QOU.EightfoldWay.ConductorSevenModular.commutant_scalar" },
});
