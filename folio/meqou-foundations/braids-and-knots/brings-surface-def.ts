import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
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
