import { proof } from "../../schema/builders";

export default proof({
  label: "prf:commutator-lemma",
  title: "Proof of Lemma 6.2.6",
  of: "lem:commutator-lemma",
  uses: ["lem:commutator-lemma"],
  cites: ["leitner2005"],
});
