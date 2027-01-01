import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-kashaev-squeeze",
  title: "Uniform Riemann-sum bound for log-sine sums and convergence of $\\frac{2\\pi}{N}\\log\\langle 4_1\\rangle_N$",
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.figure_eight_kashaev_riemann_squeeze_package",
    validation: "leanok",
  },
  uses: ["lem:figure-eight-kashaev-saddle-analysis", "prop:figure-eight-kashaev-habiro-reading"],
  proofs: ["prf:figure-eight-kashaev-squeeze"],
  cites: ["kashaev1997", "murakami-murakami2001", "andersen-hansen2006", "murakami-h2010"],
  tags: ["kashaev", "volume-conjecture", "riemann-sum", "clausen", "figure-eight"],
});
