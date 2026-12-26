import { proof } from "../../schema/builders";

export default proof({
  label: "prf:macdowell-mansouri-decomposition",
  of: "prop:macdowell-mansouri-decomposition",
  title: "Proof of the quadratic curvature density of the shifted curvature splits into an Euler term, a Palatini term and twenty-four times the coframe determinant",
  lean: { ref: "qou:QOU.StandardModel.HadronBondMassTowerAndDiracSquareBridges.macdowell_mansouri_quadratic_palatini_and_cartan_solder_equivalence" },
  uses: ["prop:macdowell-mansouri-decomposition"],
});
