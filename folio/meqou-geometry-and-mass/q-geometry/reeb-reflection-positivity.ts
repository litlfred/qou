import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-reflection-positivity",
  renamedFrom: ["def:thermal-reflection-positivity"],
  defines: ["reeb-reflection-positivity"],
  title: "Reflection positivity for an algebra with an ordered-ring flow",
  lean: { ref: "qou:QOU.Core.ThermalReflectionPositivity.ReflectedFlow.ReflectionPositive", validation: "not_checked" },
  uses: [
    "meqou-foundations:def:reeb-thermal-circle",
    "meqou-foundations:def:quantum-gauge-group",
  ],
  cites: ["osterwalder1973", "osterwalder1975"],
  tags: ["reflection-positivity", "osterwalder-schrader", "reeb", "thermal-circle"],
});
