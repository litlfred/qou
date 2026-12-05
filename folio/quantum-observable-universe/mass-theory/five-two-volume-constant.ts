import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-volume-constant",
  title:
    "The $5_2$ volume constant $3\\,D(y_1)$: angle and dilogarithm forms, a three-tetrahedron triangulation, and edge equations equal to the saddle cubic",
  tags: [
    "hyperbolic-volume",
    "ideal-tetrahedron",
    "gluing-equations",
    "five-two",
    "bloch-wigner",
  ],
  lean: {
    ref: "qou:QOU.Knot.FiveTwoVolume.VOL_5_2_two_forms",
    validation: "leanok",
  },
  uses: [
    "thm:kummer-bloch-wigner-identity",
    "prop:ideal-tetrahedron-relabelling-invariance",
    "thm:ideal-tetrahedron-law-of-sines",
  ],
  cites: ["thurston1978", "neumann-zagier1985", "culler2024", "ohtsuki2016"],
});
