import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ideal-q-tetrahedron-shape",
  title: "The angles of the ideal $q$-tetrahedron, and its mirror image",
  tags: ["ideal-tetrahedron", "mirror-image", "q-deformation", "cotangent"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.QTetrahedron.ideal_q_tetrahedron",
    validation: "leanok",
  },
  uses: ["def:ideal-q-tetrahedron"],
  proofs: ["prf:ideal-q-tetrahedron-shape"],
  cites: ["thurston1978"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean, sorry-free: `ideal_q_tetrahedron`. The algebra is `QOU.Core.QTetrahedronShape.QShapePair` over every commutative ring in which q is a unit.",
    },
  ],
});
