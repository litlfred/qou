import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:ccg-crossed-module-structure",
  lean: { ref: "qou:QOU.LiftingDescent.ccg_crossed_module_structure",
    validation: "not_checked",
  },
  title: "Crossed-module structure on $(\\mathrm{SU}_{q_n}(2), \\mathcal{O}_M^{\\times})$",
  tags: ["crossed-module", "central-extension", "peiffer-identity", "gerbe-band"],
  uses: [],
  proofs: ["prf:ccg-crossed-module-structure"],
  cites: ["yekutieli2014-descent"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Statement narrowed (owner: \"Fix all as proposed\", 2026-12-07): the boundary $\\partial(a) = a \\cdot \\mathbf{1}$ needs the scalars in the group, which holds for the group of invertible sections of the level-$n$ algebra and fails for the compact group $\\mathrm{SU}(2)$, whose only scalars are $\\pm\\mathbf{1}$. The previous text read: \"At each level $n$, the pair $(\\mathrm{SU}_{q_n}(2), \\mathcal{O}_M^{\\times})$ is a crossed module, with boundary $\\partial(a) = a \\cdot \\mathbf{1}$ and conjugation action $g \\cdot a = g a g^{-1}$.\"" },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration ccg_crossed_module_structure proves only that a crossed module exists at each level, taken from the groupoid's own data; that $(\\mathrm{SU}_{q_n}(2), \\mathcal{O}_M^\\times)$ with $\\partial(a) = a \\cdot \\mathbf{1}$ and conjugation satisfies the crossed-module axioms is not formalised.",
    },
  ],
});
