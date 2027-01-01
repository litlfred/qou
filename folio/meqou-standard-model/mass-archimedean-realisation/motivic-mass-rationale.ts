import { remark } from "../../schema/builders";

export default remark({
  label: "rem:motivic-mass-rationale",
  title: "Motivic mass measure across singular intermediate states and archimedean realization",
  interprets: "def:motivic-mass-measure",
  tags: ["motivic", "mass", "lefschetz", "arc-space"],
  uses: [
    "thm:wedderburn-mass-formula",
    "def:motivic-mass-measure",
    "ident:mass-endomorphism-tower",
    "def:vacuum-volume-scale",
    "def:archimedean-realization-functor",
  ],
});
