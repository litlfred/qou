import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:qou-exists-axiom-4",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.exists_axiom_4_volume",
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
      body: "The Lean file proves the classical case on $R^2$ over any commutative ring: $\\epsilon$ is alternating, normalised and $\\mathrm{SL}_2(R)$-invariant. The $q$-deformed determinant of $\\mathcal{O}_q(\\mathrm{SL}(2))$ is in the remark and cited, not formalised.",
    },
  ],
});
