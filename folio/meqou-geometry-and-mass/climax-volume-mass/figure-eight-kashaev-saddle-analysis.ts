import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-kashaev-saddle-analysis",
  renamedFrom: ["lem:figure-eight-kashaev-saddle"],
  title:
    "Saddle analysis of $\\langle 4_1 \\rangle_N$: the log-sine form, the two critical points, and the global minimum of $\\mathrm{Cl}_2$",
  tags: [
    "kashaev",
    "volume-conjecture",
    "saddle-point",
    "clausen",
    "figure-eight",
  ],
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.kashaev_saddle",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-kashaev-habiro-reading"],
  proofs: ["prf:figure-eight-kashaev-saddle-analysis"],
  cites: ["andersen-hansen2006", "murakami-murakami2001", "milnor1982"],
});
