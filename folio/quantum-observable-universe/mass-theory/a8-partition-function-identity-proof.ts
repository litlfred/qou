import { proof } from "../../schema/builders";

export default proof({
  label: "prf:a8-partition-function-identity",
  title: "Proof of Habiro coefficient $a_8(X)$ partition-function identity: $a_8(X) = \\sum_{n=1}^{5} p(n)\\,X^{5-n}$",
  uses: ["prop:a-8-partition-function-identity"],
});
