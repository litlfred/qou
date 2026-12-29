import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lichnerowicz",
  title: "Argument for the reduction of the categorical Lichnerowicz conjecture",
  cites: ["lichnerowicz1963", "mesland-rennie2024"],
  uses: ["rem:categorical-lichnerowicz-reduction", "prop:podles-spinor-curvature-trace", "prop:reeb-clifford-weitzenbock"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean theorem `QOU.CategoricalLichnerowicz.categorical_lichnerowicz` has the same shape as the reduction: the Weitzenböck identity and the curvature identification are its hypotheses, and it proves both conclusions, including $\\Delta^q_\\nabla = \\mathfrak{D}_\\nabla^2$ when $c(R^q_\\nabla) = 0$; the curvature term is an element of the algebra, so no scalar $\\tfrac14$ enters. The expansion of $\\mathfrak{D}_\\nabla^2$ above is `dirac_sq`, in any algebra over a commutative ring. $\\square$»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \" of the [categorical instanton](#def:categorical-instanton)\" (forward link to a later section; the conjecture names the background as the categorical-instanton saddle.)" },
  ],
});
