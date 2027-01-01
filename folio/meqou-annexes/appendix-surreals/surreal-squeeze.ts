import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:surreal-squeeze",
  title:
    "Surreal squeeze: standard-scale cost dominates infinitesimal dissipation",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.surreal_squeeze_nonarchimedean",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:lem:nonarchimedean-reeb-squeeze"],
  tags: [
    "surreal",
    "squeeze",
    "error-bounds",
    "millennium-problem",
    "classical-limit",
  ],
});
