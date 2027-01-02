import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-self-duality-forces-lp-dual-extraction",
  title: "Proof that the operator-selection LP dual lives on the Markov quotient and its optimal prices are shadow prices",
  uses: ["prop:frobenius-self-duality-forces-lp-dual-extraction", "prop:markov-quotient-frobenius-self-duality", "prop:partition-shadow-prices"],
});
