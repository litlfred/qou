import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-eigenspace",
  lean: { ref: "qou:QOU.TopologicalMass.cat_eigenspace_decomposition",
    validation: "not_checked",
  },
  title: "Eigenspace decomposition of the categorical mass integrand",
  tags: ["descent-involution", "frobenius-norm", "categorical-trace", "mass"],
  uses: [
    "def:mass-identity",
    "meqou-foundations:prop:descent-eigenspaces",
  ],
  proofs: ["prf:topological-mass-cat-eigenspace"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-28",
      body: "The second identity is stated for $\\lVert\\mathrm{tr}(\\alpha)\\rVert^2$ and no longer for the mass. By def:mass-identity the mass is the ring element $\\int_A \\circ \\Psi \\circ \\varrho$, with no absolute value, and the categorical trace of the integrand is in general a different quantity. The Lean theorem cat_eigenspace_trace_sq drops the hypothesis that a real number $m$ equals $\\lVert\\mathrm{tr}\\,\\alpha\\rVert$.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean matches the statement: cat_eigenspace_decomposition takes $\\hat{\\tau}_n = \\ell_n \\circ \\mathfrak{d}_{n+1}$ with $\\mathfrak{d}_{n+1} \\circ \\ell_n = \\mathrm{id}$ on a complex inner product space and (S) as the hypothesis hS, and proves $\\langle \\hat{\\tau}_n\\alpha, \\alpha - \\hat{\\tau}_n\\alpha \\rangle = 0$ and $\\lVert\\alpha\\rVert^2 = \\lVert\\hat{\\tau}_n\\alpha\\rVert^2 + \\lVert\\alpha - \\hat{\\tau}_n\\alpha\\rVert^2$; cat_eigenspace_trace_sq takes the trace condition $\\mathrm{Re}(a \\bar b) = 0$ and proves the second identity; trace_orthogonality_needed shows the trace condition is not automatic. The construction of $\\alpha$ from $(\\int_A \\otimes \\mathrm{id}) \\circ \\Delta \\circ \\varrho$ is not formalised; $\\alpha$ is an arbitrary element.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body: "**§7c base-ring note (archimedean specialisation).** The Lean module `lean/QOU/MassTheory/cat_eigenspace_decomposition.lean` works in a complex inner product space and takes norms of the integrand and of its trace; a norm is archimedean by definition. The `ℝ` is therefore forced by the statement itself rather than chosen, so the block sits on the archimedean side of the §7c wall by construction.",
    },
  ],

});
