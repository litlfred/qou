import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Lean ref moved to `QOU.aether_radial_chart` (lean/QOU/Transcendental/Core/AetherRadialChart.lean), over any normed field: (1) $Z = 0$ iff $\\alpha_H = 0$ in the chart; (2) $\\|Z\\| \\to \\infty$ when $\\iota_\\xi\\alpha \\to 0$ with $\\|\\alpha_H\\| \\ge c > 0$; (3) the $q \\to \\infty$ limit and (4) the $q \\to 1^+$ limit under the statement's hypotheses, stated with `Filter.Tendsto`; (5) $\\hbar_q = 1 - q^{-1} \\to 0$ as $q \\to 1$. The rotation law is a hypothesis of the statement and is not derived; the old target `aether_radial_coordinate`, which reads it off a class field, is kept. This supersedes the 2026-11-29 caveat." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration aether_radial_coordinate proves $\\mathcal{L}_\\xi Z = J\\hbar_q Z$ by projecting the field claim_reeb_rotation of the context class SubstrateRadialContext, so it assumes the conclusion; the limits $Z \\to 0$ as $q \\to \\infty$ and $Z \\to \\infty$ as $q \\to 1$ are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:aether-radial-coordinate",
  renamedFrom: ["prop:substrate-radial-coordinate"],
  lean: { ref: "qou:QOU.aether_radial_chart",
    validation: "not_checked",
  },
  title: "Aether parameter as the radial coordinate",
  proofs: ["prf:aether-radial-coordinate"],
  tags: ["substrate", "projective", "boson", "fermion"],
  uses: [
    "def:contact-affine-chart",
    "def:fermion-boson-decomposition",
    "def:quantum-planck-constant",
    "ex:q-reeb-flow",
    "prop:reeb-u1-chart-swap",
  ],
});
