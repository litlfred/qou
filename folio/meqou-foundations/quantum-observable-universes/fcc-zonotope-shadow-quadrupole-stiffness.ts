import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-zonotope-shadow-quadrupole-stiffness",
  renamedFrom: ["prop:fcc-missing-bond-quadrupole-stiffness"],
  title: "Quadrupole stiffness of the six-axis face-centred cubic shadow functional about the ball and one-sided cusp slopes at the Wulff zonotope",
  lean: {
    ref: "qou:QOU.Nuclear.FCCMissingBondStiffness.stiffness_closed_form",
    validation: "leanok",
  },
  uses: ["prop:quadrupole-axisymmetric-jet-shape-factors"],
  cites: ["matheron1975", "schneider2014", "mackenzie-moore-nicholas1962", "bohr-wheeler1939"],
  proofs: ["prf:fcc-zonotope-shadow-quadrupole-stiffness"],
  tags: ["fcc-lattice", "zonotope", "wulff-shape", "quadrupole-stiffness", "spherical-design", "convex-geometry"],
});
