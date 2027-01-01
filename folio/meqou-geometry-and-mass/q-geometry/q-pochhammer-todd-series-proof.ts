import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-todd-series",
  title: "Proof of the formal Bernoulli--Todd expansion for the $q$-Pochhammer logarithm",
  of: "prop:q-pochhammer-todd-series",
  uses: ["prop:q-pochhammer-todd-series"],
});
