import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-unique",
  title: "Uniqueness of categorical connections (up to gauge)",
  lean: { ref: "qou:QOU.CategoricalConnection.affine_over_derivations",
    validation: "not_checked",
  },
  uses: ["prop:categorical-connection-exists"],
  proofs: ["prf:categorical-connection-unique"],
  tags: ["uniqueness", "connection", "gauge"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `CategoricalConnection.affine_over_derivations` proves the affine structure for a possibly noncommutative $A$ and a bimodule $M$ (here $A \\otimes \\Omega^1(A)$), with the Leibniz rule of the definition written as `IsLeibnizMap`: the difference of two connections is a Leibniz map, adding a Leibniz map to a connection gives a connection, and the translating derivation is unique. Nonemptiness is prop:categorical-connection-exists. The identification of the derivations with $\\Omega^1(A) \\otimes \\mathrm{Ad}(A)$ is stated only where it is made, and is not formalised. The older `unique_up_to_derivation` (commutative $A$, Mathlib `Derivation`) and `unique_up_to_gauge` stay in the file." },
  ],
});
