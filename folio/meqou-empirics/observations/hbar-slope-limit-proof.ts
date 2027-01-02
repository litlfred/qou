import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hbar-slope-limit",
  of: "prop:hbar-slope-limit",
  title: "Proof of the slope in $\\hbar$",
  uses: ["prop:hbar-slope-limit"],
  lean: { ref: "qou:QOU.Observations.HbarSlope.hbar_slope_statement" },
});
