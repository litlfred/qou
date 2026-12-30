import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pn-averaging-uniqueness",
  title: "Proof of the bar-invariance criterion for p-n interface averagings",
  uses: ["prop:pn-averaging-uniqueness", "meqou-foundations:def:bar-involution"],
});
