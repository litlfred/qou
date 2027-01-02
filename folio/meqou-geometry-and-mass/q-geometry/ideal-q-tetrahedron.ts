import { definition } from "../../schema/builders";

export default definition({
  label: "def:ideal-q-tetrahedron",
  title: "The ideal $q$-tetrahedron",
  tags: ["ideal-tetrahedron", "hyperbolic-volume", "q-deformation"],
  defines: ["ideal-q-tetrahedron"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.QTetrahedron.qShape",
    validation: "leanok",
  },
  uses: ["thm:ideal-tetrahedron-volume"],
  examples: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-28",
      body: "Named `ideal $q$-tetrahedron` to keep it apart from the combinatorial `QOU.QTetrahedron` (K4 with spin colours) and from the $q$-tetrahedron algebra.",
    },
  ],
});
