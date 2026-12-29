import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-descended",
  lean: { ref: "qou:QOU.TopologicalMass.CatDescended.cat_descended_trace_eq_of_descent",
    validation: "not_checked",
  },
  title: "Trace of the descended term",
  tags: ["descent", "categorical-trace", "ascent-embedding", "mass"],
  uses: ["lem:topological-mass-cat-eigenspace"],
  proofs: ["prf:topological-mass-cat-descended"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Narrowed by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 2 and 3). The old statement, $\\lVert \\mathrm{tr}(\\hat\\tau_n(\\alpha)) \\rVert = \\mathfrak{m}(\\varrho_0)$, used two steps that are not proved: the identification of the descended integrand with the base-level one, now the stated hypothesis (D), and the reading of the base-level mass as a norm of a trace, now rem:topological-mass-cat-descended-mass-reading. Bean qou-y6b1 tracks both. lean.ref names the conditional form; the unconditional trace identity is `cat_descended_trace_eq` in the same module." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/TopologicalMass/cat_descended_is_base_mass.lean` " +
        "carries `baseMass` and `baseTrace` as physical quantities. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction. Superseded 2026-12-11: the statement is now the " +
        "trace identity over a commutative ring `R`, proved by " +
        "`cat_descended_trace_eq` / `cat_descended_trace_eq_of_descent` with " +
        "no real numbers and no norm.",
    },
  ],

});
