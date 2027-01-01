import { proposition } from "../../schema/builders";

/**
 * The square of the Hodge star on the quantum exterior algebra with a
 * diagonal metric (bean qou-zavw).
 */
export default proposition({
  label: "prop:quantum-hodge-square",
  title: "The square of the Hodge star on the quantum exterior algebra",
  proofs: ["prf:quantum-hodge-square"],
  lean: { ref: "qou:QOU.QuantumGroup.QuantumHodgeSquare.quantum_hodge_square" },
  uses: ["def:categorical-hodge-star", "prop:categorical-hodge-star-unique"],
  cites: ["majid2017-hodge-braided-fourier", "zampini2012-hodge-quantum-spheres"],
  tags: ["hodge-star", "q-deformation", "self-duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumGroup.QuantumHodgeSquare.quantum_hodge_square. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "status", date: "2026-12-27", body: "Owner card 2026-12-27 19:57:14Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqg5GRrZwvKWKh5TodNjZEHdf), option \"Open it, merge when checks pass\" on \"Correct the Hodge star blocks that claim star^2 = id?\". Bean qou-zavw. Lean: QOU/QuantumGroup/QuantumHodgeSquare.lean (inv_add_inv, top, pairing_nondegenerate, star, star_spec, star_unique, star_star, star_star_eq_self_iff, star_star_two_four, star_star_classical), over a commutative ring with q a unit; axioms propext, Classical.choice, Quot.sound. The model is the pairing into top degree of the quantum exterior algebra with a metric diagonal on monomials." },
  ],
});
