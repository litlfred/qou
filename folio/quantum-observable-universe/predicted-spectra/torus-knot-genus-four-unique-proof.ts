import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-genus-four-unique",
  title: "Proof of Genus-$4$ torus knots: $\\{T_{2,9}, T_{3,5}\\}$ are the only solutions",
  uses: ["prop:torus-knot-genus-four-unique"],
});
