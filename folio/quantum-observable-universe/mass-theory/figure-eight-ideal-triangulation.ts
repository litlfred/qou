import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-ideal-triangulation",
  title:
    "Two regular ideal tetrahedra: the $4_1$ gluing equations reduce to $w^2 - w + 1 = 0$ and the volume is $2\\,\\mathrm{Cl}_2(\\pi/3)$",
  tags: [
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "gluing-equations",
    "figure-eight",
    "eisenstein",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightTri.figureEightTriangulation_volume",
    validation: "leanok",
  },
  uses: [
    "thm:kummer-bloch-wigner-identity",
    "prop:figure-eight-kashaev-habiro-reading",
  ],
  cites: ["thurston1978", "milnor1982"],
});
