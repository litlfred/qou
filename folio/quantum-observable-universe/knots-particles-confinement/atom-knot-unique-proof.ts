import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-knot-unique",
  title: "Proof of Uniqueness of the atom-knot up to Markov equivalence",
  uses: ["prop:atom-knot-unique"],
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotUnique.atom_knot_unique_markov" },
});
