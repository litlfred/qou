import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:reeb-bundle-complement-equals-volume",
  label: "rem:hyperbolic-knot-positive-volume-via-reeb",
  title:
    "Garside / Borromean trajectories have positive hyperbolic volume via Reeb",
  tags: [
    "hyperbolic-volume",
    "borromean-rings",
    "jsj-decomposition",
    "garside-element",
    "reeb-flow",
    "figure-eight",
  ],
  uses: [
    "conj:reeb-bundle-complement-equals-volume",
    "rem:garside-as-compound-flow",
    "thm:borromean-complement",
  ],
});
