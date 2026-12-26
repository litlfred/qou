import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cubical-flat-disc-unique-minimal-surface",
  title: "On the cubic lattice of any dimension the flat disc is the unique smallest surface spanning a planar rectangle, over any coefficient ring",
  lean: { ref: "qou:QOU.StandardModel.CubicalMinimalSurface.eq_flat_of_card" },
  uses: ["prop:plaquette-loop-area-law"],
  tags: ["wilson-loop", "area-law", "string-tension", "lattice-surface"],
  proofs: ["prf:cubical-flat-disc-unique-minimal-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers CubicalMinimalSurface. Any commutative ring of coefficients with 0 different from 1. Sorry-free, no measured value." },
  ],
});
