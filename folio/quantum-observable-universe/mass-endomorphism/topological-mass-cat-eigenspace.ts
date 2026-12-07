import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-eigenspace",
  lean: { ref: "qou:QOU.MassTheory.cat_eigenspace_decomposition",
    validation: "not_checked",
  },
  title: "Eigenspace decomposition of the categorical mass integrand",
  tags: ["descent-involution", "frobenius-norm", "categorical-trace", "mass"],
  uses: [
    "def:mass-identity",
    "prop:descent-eigenspaces",
  ],
  proofs: ["prf:topological-mass-cat-eigenspace"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Statement restated (owner approved): the *-compatibility hypothesis is replaced by (S), self-adjointness of the descent idempotent for the Frobenius inner product, and alpha is read in End_C(A_{n+1}) by left multiplication. The Lean declaration cat_eigenspace_decomposition does not carry (S) or the trace condition Re(a conj b) = 0, and adds the norms linearly; the formaliser should state the image/kernel orthogonality from (S) and the Pythagorean identity under the trace condition." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cat_eigenspace_decomposition is a definition of a proposition and proves nothing, and it adds the two norms linearly rather than in quadrature as the statement does; the orthogonal decomposition of $\\alpha$ and the Pythagorean identity for $\\mathfrak{m}(\\varrho)^2$ are not formalised." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/TopologicalMass/cat_eigenspace_decomposition.lean` " +
        "carries a norm `nrm : ℝ → ℝ` and the mass `m_rho`; a norm is archimedean by definition. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
