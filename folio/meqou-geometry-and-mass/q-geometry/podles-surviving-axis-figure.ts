import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:podles-surviving-axis",
  caption:
    "For $q > 0$, $q \\neq 1$, at most five of the $60$ rotations of the icosahedron are left on a Podleś sphere. Here a five-fold axis is upright. With a three-fold axis upright, three rotations would be left. Right: the points where the Poisson bracket vanishes on two of the Podleś spheres, the standard and the equatorial, in the limit $q \\to 1$. A half-turn about a horizontal axis changes the sign of the bracket only on the equatorial sphere.",
  uses: ["prop:podles-spinor-curvature-trace"],
  tags: ["podles-sphere", "icosahedral", "symmetry"],
});
