import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hypercubic-symmetry-forces-isotropic-quadratic-symbol",
  of: "prop:hypercubic-symmetry-forces-isotropic-quadratic-symbol",
  title: "Proof of a quadratic momentum symbol invariant under the four-dimensional hypercubic group is isotropic, while permutations alone allow an anisotropic term and anisotropy first appears at quartic order",
  lean: { ref: "qou:QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.b4_quartic_anisotropy_witness" },
  uses: ["prop:hypercubic-symmetry-forces-isotropic-quadratic-symbol"],
});
