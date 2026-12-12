import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sorting-color-energy",
  title: "Proof of Sorting deposits energy $q + q^{-1}$ per crossing in the colour fibre",
  uses: ["prop:sorting-color-energy", "def:sorting-color-energy-gap"],
  cites: ["bjorner-brenti2005"],
});
