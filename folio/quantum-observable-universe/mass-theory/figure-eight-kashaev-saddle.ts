import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:figure-eight-kashaev-saddle",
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
    ref: "qou:QOU.Knot.FigureEightVolume.neg_Cl_2_pi_div_three_le",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-kashaev-habiro-reading"],
  cites: ["andersen-hansen2006", "murakami-murakami2001", "milnor1982"],
});
