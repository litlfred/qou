import { proof } from "../../schema/builders";

export default proof({
  label: "prf:divided-power-series-composition-and-jets",
  of: "thm:divided-power-series-composition-and-jets",
  title:
    "Proof of the divided-power augmentation structure, series composition, " +
    "Chen signatures, and Bessel--Siegel differential equations",
  uses: [
    "thm:divided-power-series-composition-and-jets",
    "thm:divided-power-exp-log",
    "thm:divided-power-generating-functions",
    "thm:formal-borel-divided-power-basis",
  ],
  cites: ["berthelot1974", "keigher1997", "koelink-swarttouw-1994", "drinfeld1991"],
});
