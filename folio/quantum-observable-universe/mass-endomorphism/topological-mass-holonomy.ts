import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-holonomy",
  lean: { ref: "qou:QOU.LiftingDescent.tm_descended_is_holonomy",
    validation: "not_checked",
  },
  title: "Descended term is the unknot-core holonomy",
  tags: ["holonomy", "ascent-embedding", "blow-up", "nonabelian-stokes"],
  uses: ["lem:topological-mass-eigenspace-decomp", "lem:topological-mass-cat-transient"],
  proofs: ["prf:topological-mass-holonomy"],
  cites: ["yekutieli2015"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean matches the statement: tm_descended_is_holonomy takes (a) ha, (b) hb, (c) hc (the transient part vanishes off the blow-up centres) and (d) hd (Stokes on $\\Sigma_0$) as hypotheses, together with locality of the multiplicative integral and the centres lying off $\\Sigma_0$, and derives $\\mathrm{MI}\\int_\\Sigma \\hat{\\tau}_n(\\alpha) = \\mathrm{Hol}_{\\nabla_A}(\\varrho_0; \\mathfrak{G})$, including the step $\\hat{\\tau}_n(\\alpha) = \\alpha$ on $\\Sigma_0$. The variant tm_descended_is_holonomy_of_blowdown derives (b) from naturality under the blow-down.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "**Lean scope.** The Lean module `lean/QOU/LiftingDescent/tm_descended_is_holonomy.lean` takes the multiplicative integral with values in an arbitrary monoid (holonomies need not commute; the blow-up product is ordered). Premises (a)–(d) of the statement are explicit hypotheses of tm_descended_is_holonomy; in the variant tm_descended_is_holonomy_of_blowdown, naturality under blow-down and collapse of the exceptional discs to points replace (b), and triviality of the exceptional-disc contributions is derived.",
    },
  ],

});
