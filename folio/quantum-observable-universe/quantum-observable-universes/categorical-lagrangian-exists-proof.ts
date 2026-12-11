import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lagrangian-exists",
  title: "Proof of existence of the categorical Lagrangian",
  uses: ["prop:categorical-lagrangian-exists", "prop:categorical-dirac-operator-exists", "def:categorical-lagrangian"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem constructs this morphism from a given Dirac operator and state, with the adjoint section fixed by the formula in the proof." },
  ],
});
