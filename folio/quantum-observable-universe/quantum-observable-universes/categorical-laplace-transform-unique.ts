import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-laplace-unique",
  title: "Uniqueness of the categorical Laplace transform",
  lean: { ref: "qou:QOU.CategoricalLaplace.unique",
    validation: "not_checked",
  },
  uses: [
    "prop:categorical-laplace-exists",
    "prop:q-exponential-unique",
  ],
  proofs: ["prf:categorical-laplace-unique"],
  tags: ["uniqueness", "laplace"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalLaplace.unique proves only that two CategoricalLaplace structures with equal transform field are equal; the characterisation of the transform as the mate of $\\Delta_q$ under the Frobenius pairing is not formalised." },
  ],
});
