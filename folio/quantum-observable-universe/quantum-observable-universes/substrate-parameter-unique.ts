import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-parameter-unique",
  renamedFrom: ["thm:substrate-parameter-unique"],
  title: "Uniqueness of the aether deformation parameter",
  lean: {
    ref: "qou:QOU.AetherParameterAlgebra.aether_parameter_every_item",
    validation: "not_checked", // Lean proof is tautological: SameQouOrigin := field equality, then unique returns h_same_qou. Narrative proof is real (3-step spectral argument) but Lean is a stub.
  },
  uses: [
    "thm:aether-parameter-exists",
    "prop:braiding-eigenvalue-extraction",
    "prop:positive-definite-dagger",
  ],
  proofs: ["prf:aether-parameter-unique"],
  tags: ["uniqueness", "substrate", "deformation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AetherParameterAlgebra.aether_parameter_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21289." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "(Resolved 2026-12-07: aether_parameter_unique' now proves that exactly one Hecke eigenvalue is positive.) The Lean declaration AetherParameter.unique returns equality of the two parameters from its hypothesis SameQouOrigin, which asserts that equality; the selection of $q$ from $\\{q, -q^{-1}\\}$ by the braiding spectrum and the positive dagger is not formalised.",
    },
  ],
});
