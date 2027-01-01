import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-kashaev-saddle-analysis",
  title: "Saddle analysis of $\\langle 4_1 \\rangle_N$: log-sine form, critical points, and global minimum of $\\mathrm{Cl}_2$",
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.kashaev_saddle",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-kashaev-habiro-reading"],
  proofs: ["prf:figure-eight-kashaev-saddle-analysis"],
  cites: ["andersen-hansen2006", "murakami-murakami2001", "milnor1982"],
  tags: ["kashaev", "volume-conjecture", "saddle-point", "clausen", "figure-eight"],
});
