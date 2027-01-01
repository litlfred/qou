import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bohr-wheeler-quadrupole-shape-factors",
  of: "prop:bohr-wheeler-quadrupole-shape-factors",
  title: "Second-order jets of the volume, surface and Coulomb integrands, integrated over the polar cosine",
  uses: ["prop:bohr-wheeler-quadrupole-shape-factors"],
  lean: {
    ref: "qou:QOU.Nuclear.BohrWheelerSpheroid.PolarMean.surface_shape_factor",
    validation: "leanok",
  },
});
