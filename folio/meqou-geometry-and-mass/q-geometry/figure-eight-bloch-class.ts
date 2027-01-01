import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:figure-eight-bloch-class",
  title: "The tetrahedra of the figure-eight complement have the Bloch class $2[\\zeta]$",
  lean: { ref: "qou:QOU.Core.FigureEightComplement.figureEight_blochClass", validation: "not_checked" },
  uses: ["thm:figure-eight-complement", "thm:ideal-tetrahedron-volume", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["thurston1978"],
  tags: ["bloch-group", "figure-eight", "knot-complement", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Item 1: `complete_iff` (`QOU.Core.FigureEightShapes`, any commutative ring) and `shapeClass_figGluing` (`QOU.MassTheory.FigureEightShapeClass`). Items 2 and 3: `figureEight_blochClass`, from `shape_of_complete`, `figureEight_exists_surgery`, `figureEight_complement` and `regulator_shapeClass`, which holds for every ideal tiling.",
    },
  ],
});
