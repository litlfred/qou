import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-kashaev-squeeze",
  of: "lem:figure-eight-kashaev-squeeze",
  title: "Proof of the uniform Riemann-sum bound and squeeze for $\\langle 4_1 \\rangle_N$",
  uses: ["lem:figure-eight-kashaev-squeeze", "lem:figure-eight-kashaev-saddle-analysis"],
  lean: { ref: "qou:QOU.Knot.FigureEightVolume.figure_eight_kashaev_riemann_squeeze_package" },
});
