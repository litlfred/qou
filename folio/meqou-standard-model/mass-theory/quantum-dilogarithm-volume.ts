import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:quantum-dilogarithm-volume",
  renamedFrom: ["prop:quantum-dilogarithm-volume"],
  defines: ["quantum-dilogarithm-volume"],
  title:
    "Quantum dilogarithm volume of the Markov trace",
  tags: [
    "quantum-dilogarithm",
    "volume",
    "markov-trace",
    "generator-volume",
    "intensive",
  ],
  lean: { ref: "qou:QOU.Archimedean.quantumDilogarithmVolume",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
});
