import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:quantum-quotient-fusion",
  title: "Quotients of quantum SL(2) that keep the fundamental comodule simple keep its fusion rule",
  proofs: ["prf:quantum-quotient-fusion"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.quantum_quotient_fusion",
    validation: "not_checked",
  },
  uses: ["def:quantum-gauge-group"],
  cites: ["podles1995"],
  tags: ["fusion", "quantum-subgroup", "quantum-group"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The algebraic lemma of bean qou-6amf (owner card 2026-12-14, 'Algebraic lemma we need'). Lean: MathlibExt/QuantumSL2/Contraction.lean (the four contractions), SquareEnd.lean (both in coefficients) and Coaction.lean (linear maps that commute with the coaction). Literature: docs/audits/2026-12-14-algebraic-podles.md.",
    },
  ],
});
