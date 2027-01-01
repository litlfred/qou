import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-zonotope-shadow-quadrupole-stiffness",
  title: "Proof of prop:fcc-zonotope-shadow-quadrupole-stiffness",
  proves: "prop:fcc-zonotope-shadow-quadrupole-stiffness",
  tags: ["fcc-lattice", "zonotope", "wulff-shape", "quadrupole-stiffness", "spherical-design", "convex-geometry"],
  lean: { ref: "qou:QOU.Nuclear.FCCMissingBondStiffness.stiffness_closed_form", validation: "leanok" },
  uses: ["prop:fcc-zonotope-shadow-quadrupole-stiffness", "prop:quadrupole-axisymmetric-jet-shape-factors"],
});
