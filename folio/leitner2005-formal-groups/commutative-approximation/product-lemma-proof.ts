import { proof } from "../../schema/builders";

export default proof({
  label: "prf:product-lemma",
  title: "Proof of Lemma 6.2.11",
  of: "lem:product-lemma",
  uses: ["lem:product-lemma"],
  cites: ["leitner2005"],
});
