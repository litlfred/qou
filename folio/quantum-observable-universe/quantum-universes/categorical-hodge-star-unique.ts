import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalHodgeStar.unique proves that two Hodge involutions with the same star morphism are equal; that the Frobenius form and volume form determine the star is not formalised." },
  ],
  label: "prop:categorical-hodge-star-unique",
  title: "Uniqueness of the categorical Hodge star",
  lean: { ref: "qou:QOU.CategoricalHodgeStar.unique_of_nondegenerate",
    validation: "not_checked",
  },
  uses: ["prop:categorical-hodge-star-exists"],
  proofs: ["prf:categorical-hodge-star-unique"],
  tags: ["uniqueness", "hodge-star"],
});
