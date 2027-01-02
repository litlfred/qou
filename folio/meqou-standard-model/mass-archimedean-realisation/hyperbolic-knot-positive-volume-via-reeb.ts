import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:borromean-complement",
  label: "rem:hyperbolic-knot-positive-volume-via-reeb",
  title:
    "Borromean trajectories have positive hyperbolic volume via Reeb, Garside trajectories volume zero",
  tags: [
    "hyperbolic-volume",
    "borromean-rings",
    "jsj-decomposition",
    "garside-element",
    "reeb-flow",
    "figure-eight",
  ],
  uses: [
    "meqou-geometry-and-mass:rem:garside-as-compound-flow",
    "thm:borromean-complement",
  ],
});
