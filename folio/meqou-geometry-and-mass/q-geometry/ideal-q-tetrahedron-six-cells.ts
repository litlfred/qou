import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ideal-q-tetrahedron-six-cells",
  title: "Six ideal $q$-tetrahedra around an edge, two at each angle",
  tags: ["ideal-tetrahedron", "edge-valence", "q-deformation"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.QTetrahedron.six_cells_iff",
    validation: "leanok",
  },
  uses: ["thm:ideal-q-tetrahedron-shape"],
  proofs: ["prf:ideal-q-tetrahedron-six-cells"],
  cites: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean, sorry-free: `six_cells_iff`, for real coefficients a, b, c.",
    },
  ],
});
