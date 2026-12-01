import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "status", date: "2026-12-01", body: "The scored β-stability line (`computations/probes/beta-stability-line.witness.json`) uses the isospin twist $\\kappa T(T+1)$ as **ruled, not derived** (owner, #10765). The symmetry energy is **not derivable in the adopted mass functional $M(W)$**. The sector weight count cancels from the normalised slot ratio, and the piece-local binding gives at most an $A$-independent $(N-Z)^2$ term (Lean `QOU.Nuclear.SymmetryEnergyShape`). The braid-channel twist is at most $\\approx 1/530$ of the classical size, and the assumed log-count map is $\\approx 1/37$ of it.", see: "docs/audits/2026-12-01-symmetry-energy-derivation-routes.md" },
  ],
  label: "prop:beta-stability",
  title: "Beta-stability line from the Skein binding Lagrangian",
  tags: [
    "stability",
    "beta-decay",
    "neutron",
    "valley-of-stability",
    "coulomb",
    "lagrangian",
  ],
  lean: { ref: "qou:QOU.Braiding.betaStabilityLine",
    validation: "not_checked",
  },
  uses: ["def:skein-binding-lagrangian"],
});
