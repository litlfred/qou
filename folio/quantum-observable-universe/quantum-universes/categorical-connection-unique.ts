import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-unique",
  title: "Uniqueness of categorical connections (up to gauge)",
  lean: { ref: "qou:QOU.CategoricalConnection.UniversalCalculus.derivation_affine",
    validation: "not_checked",
  },
  uses: ["prop:categorical-connection-exists", "prop:categorical-connection-exists-braided"],
  proofs: ["prf:categorical-connection-unique"],
  tags: ["uniqueness", "connection", "gauge"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Fill-lean (bean qou-wsqv; review R5 finding that the Lean covered only the commutative module case): lean.ref moved from QOU.CategoricalConnection.unique_up_to_derivation (commutative R-algebra, A-module M) to QOU.CategoricalConnection.UniversalCalculus.derivation_affine: for a monoid object A of a preadditive monoidal category and any A-bimodule object M, two morphisms A → M satisfying the Leibniz rule differ by exactly one such morphism. The old theorem stays in categorical-connection-unique.lean as the commutative special case. Non-emptiness now rests on prop:categorical-connection-exists (commutative) and prop:categorical-connection-exists-braided (monoid object with ker μ). The R-module structure on Der and the identification with Ω¹(A) ⊗ Ad(A) are not formalised.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration CategoricalConnection.unique_up_to_gauge proves that two connections with the same Leibniz right-hand side are equal, using that the multiplication is epi; that the difference of two connections lies in $\\Omega^1(A) \\otimes \\mathrm{Ad}(A)$ and the affine structure are not formalised.",
    },
  ],
});
