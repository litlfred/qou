import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:quantum-dilogarithm-binding-energy",
  title:
    "Nuclear binding energy from the quantum dilogarithm volume",
  tags: [
    "quantum-dilogarithm",
    "binding-energy",
    "q-value",
    "topological-mass",
  ],
  lean: { ref: "qou:QOU.Archimedean.quantum_dilogarithm_volume",
    validation: "not_checked",
  },
  uses: ["def:quantum-dilogarithm-volume", "conj:topological-mass-formula", "conj:quantum-dilogarithm"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Tracked by bean `qou-mfv6`." },
  ],
});
