import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:whitehead-link-bloch-class",
  title: "The complement of the Whitehead link is four ideal tetrahedra of the shape $i$, with the Bloch class $4[i]$",
  lean: { ref: "qou:QOU.Core.WhiteheadComplement.whitehead_blochClass", validation: "not_checked" },
  uses: ["thm:two-three-move", "thm:figure-eight-complement", "prop:gluing-criterion", "thm:ideal-tetrahedron-volume", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  cites: ["thurston1978", "neumann-yang1999"],
  tags: ["bloch-group", "whitehead-link", "knot-complement", "ideal-tetrahedron", "hyperbolic-volume"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "All items: `whitehead_blochClass`. Item 1: `whitehead_complement`, from `Word.whitehead_table`, `whitehead_isMove` and `Glue.IsMove.exists_homeomorph`; the planar-diagram code is checked in `Word.whitehead_code`. Item 2: `complete_iff` (`QOU.Core.WhiteheadShapes`) and `shapeClass_whGluing`. Item 3: `tetrahedra_hyperbolic` and `shape_of_complete`. Item 4: `regulator_whiteheadClass`.",
    },
  ],
});
