import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-hodge-square",
  of: "prop:quantum-hodge-square",
  title: "Proof of the square of the Hodge star on the quantum exterior algebra",
  uses: ["prop:quantum-hodge-square", "prop:categorical-hodge-star-unique"],
  cites: [],
  lean: { ref: "qou:QOU.QuantumGroup.QuantumHodgeSquare.quantum_hodge_square" },
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: QOU/QuantumGroup/QuantumHodgeSquare.lean. Item 1 pairing_nondegenerate, star_spec, star_unique; item 2 inv_add_inv, star_star, star_star_eq_self_iff; item 3 star_star_classical; item 4 star_star_two_four. Forms are coefficient functions on subsets of Fin n; ring-first; axioms propext, Classical.choice, Quot.sound." },
  ],
});
