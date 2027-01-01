import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:figure-eight-bloch-class",
  title: "The tetrahedra of the figure-eight complement have the Bloch class $2[\\zeta]$",
  lean: { ref: "qou:QOU.Core.FigureEightComplement.figureEight_blochClass", validation: "not_checked" },
  uses: ["thm:figure-eight-complement", "prop:gluing-criterion", "thm:ideal-tetrahedron-volume", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["thurston1978", "neumann-zagier1985"],
  tags: ["bloch-group", "figure-eight", "knot-complement", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `figureEight_blochClass`. Item 1 comes from `complete_iff` (`QOU.Core.FigureEightShapes`) and `shapeClass_figGluing` (`QOU.MassTheory.FigureEightShapeClass`), item 2 from `figureEight_complement` and `regular_of_complete`, which uses `completenessEquations_of_completeAtlas` (now without a hypothesis on the angle sums), `exists_curve_around` and `edgeProd_of_completenessEquations`. Item 3 comes from `figureEight_exists_surgery` and `regulator_shapeClass`, which holds for every ideal tiling.",
    },
  ],
});
