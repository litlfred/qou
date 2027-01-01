import { proof } from "../../schema/builders";

export default proof({
  label: "prf:time-commutator",
  title: "Proof of the rules for the commutator of time with multiplication",
  uses: ["prop:time-commutator", "def:time-difference", "prop:categorical-time-calculus"],
});
