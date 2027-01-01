import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bernoulli-integer-recursion",
  renamedFrom: ["prf:bernoulli-numbers-integer-recursion"],
  title: "Proof of the division-free integer recursion for Bernoulli numbers",
  of: "prop:bernoulli-integer-recursion",
  uses: ["prop:bernoulli-integer-recursion"],
});
