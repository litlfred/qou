import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ideal-q-tetrahedron-figure-eight",
  title: "Two ideal $q$-tetrahedra glue to the figure-eight complement only at $q = 1$",
  tags: ["figure-eight", "gluing-equations", "ideal-tetrahedron", "hyperbolic-volume"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.QTetrahedron.figure_eight_only_at_one",
    validation: "leanok",
  },
  uses: ["thm:ideal-q-tetrahedron-shape", "prop:figure-eight-ideal-triangulation", "thm:ideal-tetrahedron-volume"],
  proofs: ["prf:ideal-q-tetrahedron-figure-eight"],
  cites: ["thurston1978"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean, sorry-free: `figure_eight_only_at_one`. The norm argument is `QOU.Core.QTetrahedronShape.eq_one_of_edge_equation`, over every commutative algebra that contains an ordered commutative ring; no division is used.",
    },
  ],
});
