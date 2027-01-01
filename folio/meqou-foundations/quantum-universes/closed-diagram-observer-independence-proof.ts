import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-diagram-observer-independence",
  title: "Proof that closed diagrams read out the same",
  uses: ["prop:closed-diagram-observer-independence", "prop:vacuum-monoid"],
});
