import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dp-formal-borel-transform",
  renamedFrom: ["thm:formal-borel-divided-power-basis"],
  title: "Formal Borel transform as a divided-power change of basis over a commutative ring",
  lean: { ref: "qou:QOU.AppendixSurreals.formal_borel_divided_power_basis", validation: "leanok" },
  proofs: ["prf:dp-formal-borel-transform"],
  uses: [
    "thm:dp-exponential-and-logarithm",
    "thm:dp-generating-functions-and-cumulants",
  ],
  cites: ["berthelot1974", "keigher1997", "ecalle1981", "sauzin2014"],
  tags: ["commutative-ring", "divided-powers", "borel-transform", "resurgence"],
});
