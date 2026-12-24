import { proof } from "../../schema/builders";

export default proof({
  of: "prop:helium-scale-balance",
  label: "prf:helium-scale-balance",
  lean: {
    ref: "qou:QOU.Observations.HeliumHartree.helium_hartree",
    validation: "leanok",
  },
  uses: ["prop:helium-scale-balance", "prop:rydberg-scale-balance"],
});
