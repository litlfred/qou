import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:chebyshev-degree-genus",
  lean: { ref: "qou:QOU.BraidsAndKnots.ChebyshevDegreeGenus.chebyshev_degree_genus_every_item",
    validation: "not_checked",
  },
  title: "Chebyshev degree equals Seifert genus for $T_{2,p}$",
  tags: ["chebyshev", "seifert-genus", "torus-knot", "hecke-recurrence"],
  uses: [],
  proofs: ["prf:chebyshev-degree-genus"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.ChebyshevDegreeGenus.chebyshev_degree_genus_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
  ],
});
