import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-kashaev-squeeze",
  renamedFrom: ["lem:figure-eight-kashaev-riemann-squeeze"],
  title:
    "A uniform Riemann-sum bound for the log-sine sums, and the squeeze $\\frac{2\\pi}{N}\\log\\langle 4_1\\rangle_N \\to 2\\,\\mathrm{Cl}_2(\\pi/3)$",
  tags: [
    "kashaev",
    "volume-conjecture",
    "riemann-sum",
    "clausen",
    "figure-eight",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.figure_eight_kashaev_riemann_squeeze_package",
    validation: "leanok",
  },
  uses: [
    "lem:figure-eight-kashaev-saddle-analysis",
    "prop:figure-eight-kashaev-habiro-reading",
  ],
  proofs: ["prf:figure-eight-kashaev-squeeze"],
  cites: ["kashaev1997", "murakami-murakami2001", "andersen-hansen2006", "murakami-h2010"],
});
