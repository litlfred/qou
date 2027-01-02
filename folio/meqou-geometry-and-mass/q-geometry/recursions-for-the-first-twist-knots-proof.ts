import { proof } from "../../schema/builders";

export default proof({
  label: "prf:recursions-for-the-first-twist-knots",
  of: "prop:recursions-for-the-first-twist-knots",
  title: "Proof: Recursions for the coloured Jones polynomials of the first four twist knots",
  uses: ["prop:recursions-for-the-first-twist-knots"],
  lean: { ref: "qou:QOU.BraidKnot.AJSixOne.coloredJones61_recursion" },
});
