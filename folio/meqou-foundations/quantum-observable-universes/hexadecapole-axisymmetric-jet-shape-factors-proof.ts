import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hexadecapole-axisymmetric-jet-shape-factors",
  title: "Proof of prop:hexadecapole-axisymmetric-jet-shape-factors",
  proves: "prop:hexadecapole-axisymmetric-jet-shape-factors",
  tags: ["jet-calculus", "legendre-polynomials", "axisymmetric-surface", "shape-factors", "hexadecapole-cost"],
  lean: { ref: "qou:QOU.Nuclear.HexadecapoleShapeCost.OcticMean.surface_shape_factor", validation: "leanok" },
  uses: ["prop:hexadecapole-axisymmetric-jet-shape-factors"],
});
