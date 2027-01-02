import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-unique",
  title: "Uniqueness of categorical connections (up to gauge)",
  lean: { ref: "qou:QOU.CategoricalConnection.UniversalCalculus.connections_affine_space",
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
    { kind: "note", date: "2026-12-11", body: "The element-level Lean declaration `CategoricalConnection.affine_over_derivations` (same file, sets with additive actions rather than objects of a monoidal category) also proves the affine structure for a possibly noncommutative $A$ and a bimodule $M$ (here $A \\otimes \\Omega^1(A)$), with the Leibniz rule of the definition written as `IsLeibnizMap`: the difference of two connections is a Leibniz map, adding a Leibniz map to a connection gives a connection, and the translating derivation is unique. Nonemptiness is prop:categorical-connection-exists. The identification of the derivations with $\\Omega^1(A) \\otimes \\mathrm{Ad}(A)$ is stated only where it is made, and is not formalised. The older `unique_up_to_derivation` (commutative $A$, Mathlib `Derivation`) and `unique_up_to_gauge` stay in the file." },
    { kind: "note", date: "2026-12-27", body: "Bean qou-ccun: lean.ref is now `connections_affine_space`, which also proves the module structure over End(1) (`MathlibExt.UnitScalars.homModule`, for a braided category) and nonemptiness. The identification of the derivations with $\\Omega^1(A) \\otimes \\mathrm{Ad}(A)$ is still stated only where it is made." },
  ],
});
