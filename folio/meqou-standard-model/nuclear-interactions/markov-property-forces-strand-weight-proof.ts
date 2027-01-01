import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-property-forces-strand-weight",
  of: "prop:markov-property-forces-strand-weight",
  title: "Proof: The Markov condition on the last strand fixes the ratio of the two strand weights to $q^2$",
  uses: ["prop:markov-property-forces-strand-weight"],
  lean: { ref: "qou:QOU.Nuclear.NucleonSplitFullTower.markov_forces_K" },
});
