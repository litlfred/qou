import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FrobeniusPairing.frobenius_pairing_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
    { kind: "status", date: "2026-12-29", body: "Second snake identity corrected in the proof and in Lean (`snake2`): it read ∑ ε(γ'_i b) γ''_i = b, which together with the first identity would force ε(ab) = ε(ba); it is ∑ γ'_i ε(γ''_i b) = b. Found by an independent review." },
    { kind: "status", date: "2026-12-29", body: "The coevaluation is now stated as a hypothesis. The definition of a quantum universe asks for none on the full aether, where one would force finite rank (Pareigis); the former wording read it off a former axiom 2." },
    { kind: "note", date: "2026-12-11", body: "Statement worded for a non-rigid category (result-completeness drain; reviewer warn of 2026-11-15): a quantum universe has no dual object A^∨, so non-degeneracy is stated as the snake identities with a coevaluation, which is what the Lean NonDegenerateFrobeniusPairing records; the module reading A → Hom_R(A, R) is the lean.ref pairing_bijective." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs the statement in the module model: `QOU.FrobeniusPairing.pairing_bijective` proves that, for an $R$-algebra with Frobenius form and copairing satisfying both snake identities, the adjoint $A \\to A^\\vee$ of $\\langle a, b \\rangle = \\int_A(ab)$ is bijective. The previous ref named the definition `frobeniusForm_exists`." },
  ],
  label: "prop:frobenius-pairing-exists",
  title: "Existence of the Frobenius pairing",
  lean: { ref: "qou:QOU.FrobeniusPairing.frobenius_pairing_every_item",
    validation: "not_checked",
  },
  uses: ["def:frobenius-pairing", "def:frobenius-hopf-aether"],
  proofs: ["prf:frobenius-pairing-exists"],
  tags: ["existence", "frobenius-pairing", "quantum-universe"],
});
