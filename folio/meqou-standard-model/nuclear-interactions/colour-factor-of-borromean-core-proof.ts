import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-factor-of-borromean-core",
  of: "prop:colour-factor-of-borromean-core",
  title: "Proof: The normalised colour trace of the Borromean core",
  uses: ["prop:colour-factor-of-borromean-core"],
  lean: { ref: "qou:QOU.QBeta.ColourFactorDeligne.colourFactorV3_eq" },
});
