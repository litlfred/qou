import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "lean.ref moved from `QOU.aether_radial_coordinate` (Core/substrate_radial_coordinate.lean), which read the rotation law off the field claim_reeb_rotation of a context class and so assumed what it stated, to `QOU.AetherRadial.aether_radial_coordinate` in the sibling file. The new theorem proves the geometric part ($Z = 0$ iff $\\alpha_H = 0$), the two limits under the stated hypotheses on the states, and that the generator $J\\hbar_q Z$ tends to zero as $q \\to 1$ given the rotation law as a hypothesis. No sorry; axioms propext, Classical.choice, Quot.sound (result-completeness drain, 2026-12-11)." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \", as the [chart-swap conjecture](#conj:reeb-u1-chart-swap) predicts\" (forward link; conj:reeb-u1-chart-swap now links back to this hypothesis.)" },
  ],
  label: "prop:aether-radial-coordinate",
  renamedFrom: ["prop:substrate-radial-coordinate"],
  lean: { ref: "qou:QOU.AetherRadial.aether_radial_coordinate",
    validation: "not_checked",
  },
  title: "Aether deformation parameter as the radial coordinate",
  proofs: ["prf:aether-radial-coordinate"],
  tags: ["substrate", "projective", "boson", "fermion"],
  uses: [
    "def:contact-affine-chart",
    "def:fermion-boson-decomposition",
    "def:quantum-planck-constant",
    "ex:q-reeb-flow",
    "conj:reeb-u1-chart-swap",
  ],
});
