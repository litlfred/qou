import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-plaquette-surface-six-faces",
  title: "Every nonempty closed surface of unit plaquettes in the cubic lattice of any dimension has at least six faces, so vacuum bubbles enter at six times the least plaquette order",
  lean: { ref: "qou:QOU.StandardModel.CubicalClosedSurfaceAnyDim.six_le_card" },
  uses: ["prop:cubical-flat-disc-unique-minimal-surface", "prop:plaquette-loop-area-law"],
  tags: ["vacuum-bubble", "lattice-surface", "wilson-loop", "strong-coupling"],
  proofs: ["prf:closed-plaquette-surface-six-faces"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers CubicalClosedSurfaceAnyDim. The three-dimensional bubble-order consequence is in CubicalClosedSurfaceSix (proof block). Sorry-free, no measured value." },
  ],
});
