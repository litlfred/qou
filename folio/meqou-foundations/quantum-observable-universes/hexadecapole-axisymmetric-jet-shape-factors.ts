import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hexadecapole-axisymmetric-jet-shape-factors",
  title: "Second-order $b^3 = 0$ jet shape factors of a hexadecapole-deformed axisymmetric body: volume, surface area, inverse-distance self-energy and cost",
  lean: {
    ref: "qou:QOU.Nuclear.HexadecapoleShapeCost.OcticMean.surface_shape_factor",
    validation: "leanok",
  },
  uses: ["prop:quadrupole-axisymmetric-jet-shape-factors"],
  cites: ["bohr-wheeler1939", "hasse-myers1988", "jackson1999"],
  proofs: ["prf:hexadecapole-axisymmetric-jet-shape-factors"],
  tags: ["jet-calculus", "legendre-polynomials", "axisymmetric-surface", "shape-factors", "hexadecapole-cost"],
});
