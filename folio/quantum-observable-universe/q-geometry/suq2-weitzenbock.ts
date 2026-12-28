import { proposition } from "../../schema/builders";

/**
 * The Weitzenböck identity on quantum SU(2): a spin shift is forced, and then
 * D² is the quantum Casimir plus a scalar on each charge sector (bean qou-vr0o).
 */
export default proposition({
  label: "prop:suq2-weitzenbock",
  title: "On quantum $SU(2)$ the square of the Dirac operator is the Casimir plus a scalar",
  proofs: ["prf:suq2-weitzenbock"],
  lean: { ref: "qou:QOU.QuantumGroup.SUq2Weitzenbock.suq2_weitzenbock" },
  uses: ["prop:podles-spinor-curvature-trace"],
  cites: ["mesland-rennie2024"],
  tags: ["lichnerowicz", "weitzenbock", "quantum-su2", "casimir", "q-deformation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/QOU/QuantumGroup/SUq2WeitzenbockStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Owner card 2026-12-27 17:56:07Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqgL9JvVJU1Z1XMUrcU3Zn66h), option \"Open it, merge when checks pass\" on \"Add the quantum SU(2) Weitzenböck identity to the paper?\". Bean qou-vr0o, the noncommuting case. Lean: QOU/QuantumGroup/SUq2Weitzenbock.lean (diracR_sq, mixing_zero_iff, diagonal_iff, casimir_raise, casimir_lower, exists_casimirCoeff, weitzenbock), over a commutative ring with q a unit, no division; axioms propext, Classical.choice, Quot.sound. Open: a spinor curvature defined from a connection whose Clifford image is the scalar of item 3; the bean stays open for it." },
  ],
});
