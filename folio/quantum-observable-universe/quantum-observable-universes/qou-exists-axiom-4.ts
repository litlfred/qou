import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:qou-exists-axiom-4",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.exists_axiom_4_volume",
    validation: "not_checked",
  },
  title: "Axiom 4 — categorical volume constraint via the quantum determinant",
  tags: ["volume-constraint", "quantum-determinant", "exterior-power", "ribbon"],
  uses: [],
  proofs: ["prf:qou-exists-axiom-4"],
  cites: ["kassel1995"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "(Resolved 2026-12-07: the Lean now proves SL₂ invariance of the determinant volume form on R² over any commutative ring.) The Lean declaration exists_axiom_4_volume proves that the volume isomorphism of a given QOU is an epimorphism; that the standard determinant on $V \\cong \\mathbb{C}^2$ satisfies the volume constraint is not formalised.",
    },
  ],
});
