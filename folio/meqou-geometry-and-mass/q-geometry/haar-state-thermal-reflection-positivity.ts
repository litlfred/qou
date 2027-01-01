import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-state-thermal-reflection-positivity",
  title: "Reflection positivity of the Haar state of $\\mathcal{O}_q(\\mathrm{SU}(2))$ on the thermal circle",
  lean: { ref: "qou:QOU.Core.ThermalReflectionPositivity.reflection_positivity_haar" },
  uses: [
    "def:reeb-reflection-positivity",
    "meqou-foundations:def:reeb-thermal-circle",
    "meqou-foundations:def:quantum-gauge-group",
  ],
  tags: ["reflection-positivity", "haar-state", "thermal-circle", "ordered-ring"],
});
