import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-descended",
  lean: { ref: "qou:QOU.TopologicalMass.CatDescended.cat_descended_trace_eq_of_descent",
    validation: "not_checked",
  },
  title: "Trace of the descended term is the base-level trace",
  tags: ["descent", "categorical-trace", "ascent-embedding", "mass"],
  uses: ["lem:topological-mass-cat-eigenspace", "def:descent-involution"],
  proofs: ["prf:topological-mass-cat-descended"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated to what the proof proves (owner card 2026-12-11, \"Apply all\"): the descent identification $\\mathfrak{d}_{n+1}(\\alpha) = \\alpha_0$ is now a hypothesis, and the conclusion is the trace identity, matching `cat_descended_trace_eq_of_descent` (generic commutative ring, finite free modules). The former conclusion $\\lVert \\mathrm{tr}(\\hat{\\tau}_n(\\alpha)) \\rVert = \\mathfrak{m}(\\varrho_0)$ is not well formed, since the mass carries no trace and no norm; deriving the descent identification and relating the trace to the mass is bean qou-y6b1.",
    },
  ],

});
