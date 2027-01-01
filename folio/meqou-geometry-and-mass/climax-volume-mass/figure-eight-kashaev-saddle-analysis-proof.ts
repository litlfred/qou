import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-kashaev-saddle-analysis",
  of: "lem:figure-eight-kashaev-saddle-analysis",
  title: "Proof of the saddle analysis of $\\langle 4_1 \\rangle_N$",
  uses: ["lem:figure-eight-kashaev-saddle-analysis", "prop:figure-eight-kashaev-habiro-reading"],
  lean: { ref: "qou:QOU.Knot.FigureEightVolume.kashaev_saddle" },
});
