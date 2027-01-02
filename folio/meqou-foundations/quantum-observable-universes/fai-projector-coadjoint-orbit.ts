import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:fai-projector-coadjoint-orbit",
  lean: { ref: "qou:QOU.Core.fai_projector_involution_and_orbit",
    validation: "not_checked",
  },
  title: "Rank-1 projectors give an involution and land in one adjoint orbit in $\\mathrm{Ad}(A)$",
  tags: ["rank-one-projector", "coadjoint-orbit", "involution", "categorical-trace"],
  uses: ["def:involutive-structure"],
  proofs: ["prf:fai-projector-coadjoint-orbit"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration `fai_projector_involution_and_orbit` proves both items: an idempotent $\\rho$ in any ring satisfies $(2\\rho - 1)^2 = 1$; and for a Hermitian idempotent $\\rho$ of trace $1$ on $\\mathbb{C}^2$, $2\\rho - 1$ is traceless and equals $u\\,\\mathrm{diag}(1,-1)\\,u^{*}$ for some $u \\in \\mathrm{U}(2)$. The identification $\\mathbb{P}(V) \\cong G/T$ with the whole orbit, a closed coadjoint orbit in $\\mathrm{Ad}(A)$, is `thm:fai-projector-coadjoint-orbit-full`, `QOU.ProjectorOrbit.projector_coadjoint_orbit`." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/Core/fai_projector_coadjoint_orbit.lean` " +
        "imports `Mathlib.LinearAlgebra.Matrix.Spectrum` and its proof runs Mathlib's spectral theorem, which has no generic-`CommRing` counterpart. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
