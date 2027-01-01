import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:five-two-bloch-class",
  title: "The tetrahedra of the $5_2$ complement have the Bloch class $3[y]$",
  lean: { ref: "qou:QOU.Core.FiveTwoComplement.fiveTwo_blochClass", validation: "not_checked" },
  uses: ["thm:five-two-complement", "cor:figure-eight-bloch-class", "prop:gluing-criterion", "thm:ideal-tetrahedron-volume", "meqou-foundations:prop:pre-archimedean-five-two-bloch-class"],
  cites: ["thurston1978", "neumann-yang1999"],
  tags: ["bloch-group", "five-two-knot", "knot-complement", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `fiveTwo_blochClass`. Item 1: `complete_iff` (`QOU.Core.FiveTwoShapes`) and `shapeClass_ftGluing` (`QOU.MassTheory.FiveTwoShapeClass`). Item 2: `fiveTwo_complement`, `shape_of_complete` and `eq_fiveTwoShape`. Item 3: `regulator_fiveTwoClass`, with `VOL_5_2` defined as three times the value of the Bloch–Wigner function at y. `exists_solution_iff` (`QOU.MassTheory.FiveTwoGluingSolutions`) shows that the equations in `FiveTwoUniversalClass` have the same solutions as this gluing.",
    },
  ],
});
