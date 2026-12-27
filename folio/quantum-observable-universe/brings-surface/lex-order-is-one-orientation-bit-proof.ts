import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lex-order-is-one-orientation-bit",
  of: "prop:lex-order-is-one-orientation-bit",
  title: "Proof of the lex part of a degree-lex order is one parity bit, two anticommuting Clifford letters in order are a complex structure, and Dirac chirality is fixed only relative to the choice of square root of minus one",
  lean: { ref: "qou:QOU.StandardModel.OneOrderingSignBits.topMonomial_perm" },
  uses: ["prop:lex-order-is-one-orientation-bit"],
});
