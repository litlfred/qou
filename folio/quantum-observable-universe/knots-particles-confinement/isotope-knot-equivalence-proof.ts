import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isotope-knot-equivalence",
  of: "prop:isotope-knot-equivalence",
  title: "Proof that the isotope relation is an equivalence relation",
  uses: ["prop:isotope-knot-equivalence", "def:isotope-knot"],
  lean: { ref: "qou:QOU.BraidKnot.AtomKnot.isIsotope_equivalence" },
});
