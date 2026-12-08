import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:qou-exists-axiom-4",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.exists_axiom_4_volume_statement",
    validation: "not_checked",
  },
  title: "Axiom 4 — categorical volume constraint via the determinant form",
  tags: ["volume-constraint", "quantum-determinant", "exterior-power", "ribbon"],
  uses: ["def:quantum-observable-universe"],
  proofs: ["prf:qou-exists-axiom-4"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-08",
      body: "The Lean file proves the classical case on $R^2$ over any commutative ring: $\\epsilon$ is alternating, normalised and $\\mathrm{SL}_2(R)$-invariant. The $q$-deformed determinant of $\\mathcal{O}_q(\\mathrm{SL}(2))$ is in the remark and cited, not formalised. The Lean reference exists_axiom_4_volume_statement conjoins volumeForm_self, volumeForm_basis and the SL₂-invariance exists_axiom_4_volume of the chapter file. The context-class declaration of the same short name in lean/QOU/Core/exists_axiom_4_volume.lean is a separate declaration and is not used by this block.",
    },
  ],
});
