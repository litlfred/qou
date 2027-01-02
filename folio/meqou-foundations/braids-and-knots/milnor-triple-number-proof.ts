import { proof } from "../../schema/builders";

export default proof({
  label: "prf:milnor-triple-number",
  title: "Proof that the triple linking number is defined exactly modulo the gcd",
  of: "prop:milnor-triple-number",
  uses: ["prop:milnor-triple-number"],
});
