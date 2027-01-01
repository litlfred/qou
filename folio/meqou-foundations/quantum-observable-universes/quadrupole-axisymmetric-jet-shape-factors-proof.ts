import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quadrupole-axisymmetric-jet-shape-factors",
  title: "Proof of prop:quadrupole-axisymmetric-jet-shape-factors",
  proves: "prop:quadrupole-axisymmetric-jet-shape-factors",
  tags: ["jet-calculus", "legendre-polynomials", "axisymmetric-surface", "shape-factors", "quadrupole-stiffness"],
  lean: { ref: "qou:QOU.Nuclear.BohrWheelerSpheroid.PolarMean.surface_shape_factor", validation: "leanok" },
  uses: ["prop:quadrupole-axisymmetric-jet-shape-factors"],
});
