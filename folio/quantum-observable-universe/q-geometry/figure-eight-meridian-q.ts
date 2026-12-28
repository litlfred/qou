import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-meridian-q",
  title: "The tetrahedra of the figure-eight complement when the meridian scales by $q$",
  tags: ["figure-eight", "gluing-equations", "holonomy", "deformation", "golden-ratio"],
  lean: {
    ref: "qou:QOU.HyperbolicVolume.QTetrahedron.figure_eight_meridian",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-ideal-triangulation", "prop:gluing-criterion"],
  proofs: ["prf:figure-eight-meridian-q"],
  cites: ["thurston1978", "murakami-h2010", "neumann-zagier1985"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean, sorry-free: `figure_eight_meridian`. The algebra is `QOU.Core.FigureEightStretchedPair`, over every commutative ring in which q is a unit. The deformation is known (Thurston, eq. 4.6.1; H. Murakami, Section 5.2, with u = log q); the one-parameter family with real u and the letter q for its parameter are our choice.",
    },
  ],
});
