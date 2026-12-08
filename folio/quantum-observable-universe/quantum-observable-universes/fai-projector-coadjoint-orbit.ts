import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fai-projector-coadjoint-orbit",
  lean: { ref: "qou:QOU.Core.fai_projector_coadjoint_orbit",
    validation: "not_checked",
  },
  title: "Rank-1 projectors give an involution and land in one adjoint orbit in $\\mathrm{Ad}(A)$",
  tags: ["rank-one-projector", "coadjoint-orbit", "involution", "categorical-trace"],
  uses: ["def:involutive-structure"],
  proofs: ["prf:fai-projector-coadjoint-orbit"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `fai_projector_coadjoint_orbit` proves only that an idempotent $\\rho$ satisfies $(2\\rho - 1)^2 = 1$; the orbit half is the separate theorem `fai_projector_coadjoint_orbit_orbit` (for Hermitian rank-1 projectors on $\\mathbb{C}^2$, $\\sigma(\\rho)$ is unitarily conjugate to $\\tfrac12\\mathrm{diag}(1,-1)$), and the identification $\\mathbb{P}(V) \\cong G/T$ with a closed coadjoint orbit in $\\mathrm{Ad}(A)$ is not formalised." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/QuantumObservableUniverse/fai_projector_coadjoint_orbit.lean` " +
        "imports `Mathlib.LinearAlgebra.Matrix.Spectrum` and its proof runs Mathlib's spectral theorem, which has no generic-`CommRing` counterpart. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
