import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-one-loop-asymptotics",
  title: "The leading constant of the figure-eight Kashaev invariant is $(2|\\tau|)^{-1/2}$, for the $1$-loop invariant $\\tau$",
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.figureEight_oneLoop_asymptotics",
    validation: "validated",
  },
  uses: [
    "meqou-geometry-and-mass:prop:figure-eight-kashaev-habiro-reading",
    "meqou-geometry-and-mass:lem:figure-eight-kashaev-saddle-analysis",
    "prop:two-bridge-one-loop-torsion",
  ],
  proofs: ["prf:figure-eight-one-loop-asymptotics"],
  cites: ["andersen-hansen2006", "dimofte-garoufalidis-2013", "garoufalidis-yoon-2024"],
  tags: ["one-loop", "volume-conjecture", "kashaev", "figure-eight", "ideal-triangulation", "saddle-point"],
});
