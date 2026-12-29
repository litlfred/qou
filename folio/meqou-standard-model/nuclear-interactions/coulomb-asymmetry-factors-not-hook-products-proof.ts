import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coulomb-asymmetry-factors-not-hook-products",
  of: "prop:coulomb-asymmetry-factors-not-hook-products",
  title: "Proof: The Coulomb and asymmetry factors are not hook products",
  uses: ["prop:coulomb-asymmetry-factors-not-hook-products"],
  lean: { ref: "qou:QOU.EightfoldWay.coulomb_and_asymmetry_chebyshev_and_laurent_identities" },
});
