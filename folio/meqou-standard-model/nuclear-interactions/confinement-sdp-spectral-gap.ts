import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:confinement-sdp",
  label: "rem:confinement-sdp-spectral-gap",
  title: "The eigenvalue gap of a crossing is not a feasibility condition",
  uses: ["meqou-geometry-and-mass:prop:confinement-sdp"],
  tags: [
    "interpretation",
    "sdp-feasibility",
    "spectral-gap",
    "deconfinement",
    "kauffman-bracket",
  ],
});
