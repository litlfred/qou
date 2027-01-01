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
    ref: "qou:QOU.Knot.FigureEightVolume.kashaev_saddle",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:lem:figure-eight-kashaev-saddle-analysis", "meqou-geometry-and-mass:prop:figure-eight-kashaev-habiro-reading"],
  cites: ["andersen-hansen2006", "murakami-murakami2001", "milnor1982"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"Item 3 is also the critical-point equation of the potential $\\theta \\mapsto \\mathrm{Im}\\,\\mathrm{Li}_2(e^{i\\theta})$ of the [dilogarithm saddle regime](#rem:dilog-saddle-regime). Items 1, 2 and 4 are the inputs that [the Riemann-sum squeeze](#lem:figure-eight-kashaev-riemann-squeeze) combines into the volume-conjecture limit for $4_1$\" The Riemann-sum squeeze refers back to this lemma." },
  ],
});
