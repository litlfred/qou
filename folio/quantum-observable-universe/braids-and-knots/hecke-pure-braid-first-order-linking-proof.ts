import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-pure-braid-first-order-linking",
  title: "Proof: twice the first-order part of a pure braid in the Hecke algebra is its signed crossing count; the Markov trace modulo $h$",
  uses: ["prop:hecke-pure-braid-first-order-linking"],
});
