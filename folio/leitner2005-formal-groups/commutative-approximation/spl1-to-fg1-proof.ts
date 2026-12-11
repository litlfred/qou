import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spl1-to-fg1",
  title: "Proof of Proposition 6.3.2",
  of: "prop:spl1-to-fg1",
  uses: ["prop:spl1-to-fg1", "lem:commutator-lemma"],
  cites: ["leitner2005"],
});
