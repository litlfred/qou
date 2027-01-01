import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:figure-eight-bloch-class",
  title: "The tetrahedra of the figure-eight complement have the Bloch class $2[\\zeta]$",
  lean: { ref: "qou:QOU.Core.FigureEightComplement.figureEight_blochClass", validation: "not_checked" },
  uses: ["thm:figure-eight-complement", "thm:ideal-tetrahedron-volume", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["thurston1978", "neumann-zagier1985"],
  tags: ["bloch-group", "figure-eight", "knot-complement", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `figureEight_blochClass`. Item 1 comes from `complete_iff` (`QOU.Core.FigureEightShapes`) and `shapeClass_figGluing` (`QOU.MassTheory.FigureEightShapeClass`), and items 2 and 3 from `shape_of_complete`, `figureEight_exists_surgery`, `figureEight_complement` and `regulator_shapeClass`, which holds for every ideal tiling.",
    },
  ],
});
