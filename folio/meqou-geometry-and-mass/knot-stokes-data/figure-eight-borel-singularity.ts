import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-borel-singularity",
  renamedFrom: ["meqou-annexes:thm:figure-eight-borel-singularity"],
  title:
    "The Borel transform of the $4_1$ state integral has its first singularity at $\\mathrm{Vol}(4_1)/\\pi$, with Stokes constant $3$",
  lean: {
    ref: "qou:QOU.QCalculus.FigureEightResurgence.figureEight_borel_singularity",
    validation: "leanok",
  },
  uses: ["prop:figure-eight-stokes-leading", "thm:figure-eight-complement"],
  cites: [
    "fantini-wheeler2024",
    "garoufalidis-gu-marino2021",
    "garoufalidis-gu-marino2023peacock",
    "garoufalidis-wheeler-modular",
    "andersen-kashaev2014",
  ],
  proofs: ["prf:figure-eight-borel-singularity"],
  tags: [
    "figure-eight",
    "state-integral",
    "resurgence",
    "borel-transform",
    "stokes-constant",
    "hyperbolic-volume",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Proved in Lean with no sorry and no axiom beyond the standard three (bean qou-3jgd, issue #21098). " +
        "Module: lean/QOU/Transcendental/QCalculus/FigureEightResurgence.lean and its folder. " +
        "The statement is about any analytic extension of the state integral; FigureEightResurgence.exists_isState proves that there is exactly one. " +
        "The general theorems used are Complex.CauchyHeine.exists_further_singularities, Complex.HalfStrip.eq_broken and " +
        "Complex.CuspGrowth.norm_le_of_axes in lean/QOU/Transcendental/MathlibExt. " +
        "In Lean the volume enters as 2 Cl_2(pi/3); that this is the hyperbolic volume is the cited block thm:figure-eight-complement.",
    },
  ],
});
