import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-unique",
  title: "Uniqueness of categorical connections (up to gauge)",
  lean: { ref: "qou:QOU.CategoricalConnection.unique_up_to_derivation",
    validation: "not_checked",
  },
  uses: ["prop:categorical-connection-exists", "conj:categorical-connection-exists-braided"],
  proofs: ["prf:categorical-connection-unique"],
  tags: ["uniqueness", "connection", "gauge"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Non-emptiness of the space of connections is now stated with its hypothesis: proved for a commutative algebra (prop:categorical-connection-exists), conditional on conj:categorical-connection-exists-braided otherwise (bean qou-wsqv). The affine structure and unique_up_to_derivation do not depend on existence.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration CategoricalConnection.unique_up_to_gauge proves that two connections with the same Leibniz right-hand side are equal, using that the multiplication is epi; that the difference of two connections lies in $\\Omega^1(A) \\otimes \\mathrm{Ad}(A)$ and the affine structure are not formalised.",
    },
  ],
});
