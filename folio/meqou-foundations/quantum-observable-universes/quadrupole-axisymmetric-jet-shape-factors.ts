import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quadrupole-axisymmetric-jet-shape-factors",
  renamedFrom: ["prop:bohr-wheeler-quadrupole-shape-factors"],
  title: "Second-order $b^3 = 0$ jet shape factors of a quadrupole-deformed axisymmetric body: volume, surface area, and inverse-distance self-energy",
  lean: {
    ref: "qou:QOU.Nuclear.BohrWheelerSpheroid.PolarMean.surface_shape_factor",
    validation: "leanok",
  },
  cites: ["bohr-wheeler1939", "hasse-myers1988", "jackson1999"],
  proofs: ["prf:quadrupole-axisymmetric-jet-shape-factors"],
  tags: ["jet-calculus", "legendre-polynomials", "axisymmetric-surface", "shape-factors", "quadrupole-stiffness"],
});
