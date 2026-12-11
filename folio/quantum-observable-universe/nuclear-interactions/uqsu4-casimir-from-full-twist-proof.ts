import { proof } from "../../schema/builders";

export default proof({
  label: "prf:uqsu4-casimir-from-full-twist",
  of: "prop:uqsu4-casimir-from-full-twist",
  title:
    "The full twist is the product of the Jucys--Murphy elements, which the seminormal form diagonalises",
  uses: [
    "prop:uqsu4-casimir-from-full-twist",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.UqSU4CasimirFromFullTwist.uqSU4_casimir_from_full_twist",
  },
});
