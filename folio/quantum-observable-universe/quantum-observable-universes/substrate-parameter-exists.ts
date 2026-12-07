import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:aether-parameter-exists",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration ArchimedeanAetherField.ofReebDecomposition constructs an aether field from a supplied constant q₀ ≥ 1 that is not a root of unity, with the Reeb data unused; the existence of q ∈ End(𝟙) for every QOU and its interpolation from the Reeb decomposition are not formalised." },
  ],
  renamedFrom: ["thm:substrate-parameter-exists"],
  title: "Existence of the aether parameter",
  lean: { ref: "qou:QOU.AetherParameterAlgebra.aether_parameter_exists",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter"],
  proofs: ["prf:aether-parameter-exists"],
  tags: ["existence", "substrate", "deformation"],
});
