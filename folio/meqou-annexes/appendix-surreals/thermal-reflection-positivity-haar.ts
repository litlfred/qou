import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:thermal-reflection-positivity-haar",
  title: "The Haar state is reflection positive on the thermal circle",
  lean: { ref: "qou:QOU.Core.ThermalReflectionPositivity.reflection_positivity_haar" },
  proofs: ["prf:thermal-reflection-positivity-haar"],
  uses: ["meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity", "def:thermal-reflection-positivity", "meqou-foundations:def:reeb-thermal-circle", "meqou-foundations:def:quantum-gauge-group"],
  tags: ["reflection-positivity", "osterwalder-schrader", "haar-state", "thermal-circle"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New (bean qou-64kc): the part of `conj:os-reflection-positivity-from-reeb` that is a theorem. Audits: docs/audits/2026-12-27-thermal-reflection-positivity.md and 2026-12-27-aether-form-is-haar-average.md." },
  ],
});
