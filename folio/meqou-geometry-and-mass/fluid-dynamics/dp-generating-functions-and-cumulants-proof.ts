import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dp-generating-functions-and-cumulants",
  renamedFrom: ["prf:divided-power-generating-functions"],
  title: "Proof of the divided-power generating-function, cumulant, involution, and Todd identities",
  of: "thm:dp-generating-functions-and-cumulants",
  uses: ["thm:dp-generating-functions-and-cumulants", "thm:dp-exponential-and-logarithm"],
  lean: { ref: "qou:MathlibExt.DividedPowerSeries.generating_functions_every_item" },
});
