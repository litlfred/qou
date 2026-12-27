import { proof } from "../../schema/builders";

export default proof({
  label: "prf:change-of-coordinates",
  title: "Proof of Proposition 6.3.1",
  of: "prop:change-of-coordinates",
  uses: ["prop:change-of-coordinates", "lem:commutator-lemma", "prop:dist-presentation", "prop:skew-poisson-from-group"],
  cites: ["leitner2005"],
});
