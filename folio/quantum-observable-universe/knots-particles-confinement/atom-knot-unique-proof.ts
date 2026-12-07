import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-knot-unique",
  title: "Proof of Uniqueness of the atom-knot up to Markov equivalence",
  uses: ["prop:atom-knot-unique"],
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotUnique.markov_trace_eq_of_hecke_image_eq" },
});
