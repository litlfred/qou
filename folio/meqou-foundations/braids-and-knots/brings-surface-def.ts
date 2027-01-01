import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 1 Option C Anick-Koszul prose integration: added exact complete-intersection Hilbert-Poincare factorization H_Bring(t) = H_{H_3}(t)/(1 - t)^2 and minimal-positive-genus uniqueness backed by QOU.GrobnerShirshov.AnickKoszulUnification (#21838) and QOU.Core.GenericAetherHilbertSeriesAndBringThetaFactorizationBridge (#21841).",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:brings-surface",
  defines: ["brings-surface"],
  lean: { ref: "qou:QOU.BringsSurface.BringsSurfaceRoot", validation: "not_checked" },
  title: "Bring's surface",
  tags: ["algebraic-geometry", "brings-surface"],
  uses: [],
  examples: ["meqou-geometry-and-mass:rem:braid-group-action", "meqou-geometry-and-mass:rem:color-tube-interpretation", "meqou-geometry-and-mass:rem:color-tube-cubic", "meqou-geometry-and-mass:rem:color-bundles", "meqou-geometry-and-mass:rem:brings-smoothness"],
});
