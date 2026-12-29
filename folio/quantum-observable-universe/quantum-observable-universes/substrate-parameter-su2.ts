import { example } from "../../schema/builders";

export default example({
  interprets: "def:aether-parameter",
  label: "ex:aether-parameter-su2",
  renamedFrom: ["ex:substrate-parameter-su2"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.DeformationParameterSU2.deformation_parameter_every_item" },
  title: "Aether deformation parameter for $\\mathrm{SU}(2)$",
  tags: ["su2", "substrate-parameter", "deformation", "chern-simons"],
  uses: ["def:aether-parameter", "ex:quantum-universe-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxz. Lean: QOU/Transcendental/HeckeTemperleyLieb/DeformationParameterSU2.lean; CompactQuantumMetrics/OqSU2BaseChange.lean for the base change and commutativity, HeckeTemperleyLieb/TruncatedRootSummary.lean for the category over every field with square roots. The page now names the semisimple category." },
  ],
});
