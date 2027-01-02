import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:two-three-move",
  title: "A 2–3 move changes the shapes by the five-term relation and does not change the space",
  lean: { ref: "qou:QOU.ShapedPachnerMove.two_three_move", validation: "not_checked" },
  uses: ["meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["neumann-zagier1985", "suslin1991"],
  tags: ["bloch-group", "five-term-relation", "pachner-move", "ideal-tetrahedron"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `two_three_move`. Items 1 to 3 are `five_shapes`, `exists_five_points`, `param_axis`, `param_outer` and `shapeClass_five_points` (`QOU.BraidsAndKnots.PachnerShapes`), over every nontrivial commutative ring. Item 4 is `Glue.IsMove.exists_homeomorph` (`QOU.Transcendental.SimplexGluing.TwoThreeMove`), from the finite description of the move in `QOU.Core.TwoThreeMove`.",
    },
  ],
});
