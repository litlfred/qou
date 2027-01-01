import { definition } from "../../schema/builders";

export default definition({
  label: "def:thermal-reflection-positivity",
  defines: ["thermal-reflection-positivity"],
  title: "Reflection positivity on the thermal circle",
  lean: { ref: "qou:QOU.Core.ThermalReflectionPositivity.ReflectedFlow.ReflectionPositive" },
  uses: ["meqou-geometry-and-mass:def:reeb-reflection-positivity", "meqou-foundations:def:reeb-thermal-circle", "meqou-foundations:def:quantum-gauge-group"],
  cites: ["osterwalder1973", "osterwalder1975"],
  tags: ["reflection-positivity", "osterwalder-schrader", "reeb", "thermal-circle"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New (bean qou-64kc). It states on the objects what `conj:os-reflection-positivity-from-reeb` took as a free proposition. The reflection inverts the flow; the half turn Z ↦ −Z does not. Audit: docs/audits/2026-12-27-thermal-reflection-positivity.md." },
  ],
});
