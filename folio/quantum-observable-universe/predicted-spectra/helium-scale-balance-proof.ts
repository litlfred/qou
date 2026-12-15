import { proof } from "../../schema/builders";

export default proof({
  of: "prop:helium-scale-balance",
  label: "prf:helium-scale-balance",
  lean: {
    ref: "qou:QOU.Observations.HeliumScaleBalance.helium_balance_of_moments",
    validation: "not_checked",
  },
  uses: ["prop:helium-scale-balance", "prop:rydberg-scale-balance"],
});
