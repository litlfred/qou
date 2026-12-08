import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-embeddable-complete",
  title: "Proof of Completeness of torus knots embeddable in the Bring's surface",
  of: "prop:torus-embeddable-complete",
  uses: ["prop:torus-embeddable-complete"],
});
