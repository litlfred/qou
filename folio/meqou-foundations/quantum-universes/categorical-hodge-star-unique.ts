import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `CategoricalHodgeStar.unique_of_nondegenerate` proves the statement for $R$-modules, with the pairing valued in an arbitrary $R$-module $W$ (here $W = \\Omega^n(A)$, so the hypothesis is the statement's $\\Omega^n$-valued non-degeneracy, not an $R$-valued one): with the wedge pairing non-degenerate in its second argument (now stated as the hypothesis of the proposition), two linear maps satisfying the defining identity for all $\\alpha, \\beta$ are equal. The categorical form under the duality hypotheses is the uniqueness half of `CategoricalHodgeStar.existsUnique_of_exactPairing`." },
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
