import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-positive-basis-for-bond-letter",
  of: "prop:no-positive-basis-for-bond-letter",
  title: "Proof: No basis with nonnegative characters expands the letter $\\sigma_1\\sigma_2^{-1}$ with nonnegative coefficients",
  uses: ["prop:no-positive-basis-for-bond-letter"],
  lean: { ref: "qou:QOU.Nuclear.BondLetterPositiveBasisNoGo.bond_letter_every_item" },
});
