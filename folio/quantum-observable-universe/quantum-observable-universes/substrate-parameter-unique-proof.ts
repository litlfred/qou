import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-parameter-unique",
  renamedFrom: ["prf:substrate-parameter-unique"],
  title: "Proof of uniqueness of the aether deformation parameter",
  lean: { ref: "qou:QOU.AetherParameterAlgebra.aether_parameter_every_item" },
  uses: ["thm:aether-parameter-unique", "thm:aether-parameter-exists", "prop:braiding-eigenvalue-extraction", "prop:positive-definite-dagger"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `aether_parameter_unique'` proves the selection over any ordered field: for $q \\neq 0$ exactly one of $q$ and $-q^{-1}$ is positive, and a positive element of $\\{q, -q^{-1}\\}$ with $q > 0$ is $q$." },
  ],
});
