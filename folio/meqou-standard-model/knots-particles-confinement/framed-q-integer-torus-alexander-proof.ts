import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framed-q-integer-torus-alexander",
  title: "Proof: differences of framed $q$-integers and torus-knot Alexander polynomials",
  lean: { ref: "qou:QOU.BraidsAndKnots.QIntegerAlexanderTorus.framed_q_integer_every_item" },
  uses: ["prop:framed-q-integer-torus-alexander"],
});
