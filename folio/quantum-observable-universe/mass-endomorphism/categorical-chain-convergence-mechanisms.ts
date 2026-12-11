import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-chain-convergence-mechanisms",
  interprets: "rem:q-beta-categorical-precision-ladder",
  lean: {
    ref: "qou:QOU.BraidKnot.markovTrace_disjointProduct_split",
    validation: "not_checked",
  },
  title:
    "Convergence of $\\mathfrak{Q}_\\beta^{\\text{cat}}$'s infinite product: per-knot c(K) brane-tower bound + inter-knot locality for split pairs (Habiro-ring interpretation)",
  uses: [
    "rem:q-beta-categorical-precision-ladder",
    "conj:archimedean-remainder-exponential-decay",
    "prop:markov-trace-recursive-reducer",
  ],
  cites: [
    "habiro2002",
    "jones1985",
    "codata2022",
  ],
  tags: [
    "habiro-ring",
    "pre-archimedean",
    "convergence",
    "linking-number",
    "locality",
    "asymptotic-freedom",
    "1ppb-roadmap",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Lean: Mechanism 2's split law is `markovTrace_disjointProduct_split`, proved from the Ocneanu axioms `IsMarkovTrace`; both now live in the library module `lean/QOU/BraidsAndKnots/MarkovTraceSplitLaw.lean` (moved from the sibling of prop:markov-trace-recursive-reducer, which imports it). The former sibling of this remark, whose `z^k` decoupling law is not the split law stated here, was retired to fsh-guts. Mechanism 1 is conj:archimedean-remainder-exponential-decay.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Mechanism 1 rests on conj:archimedean-remainder-exponential-decay. Mechanism 2 states factorisation for split pairs, which follows from the split form of the recursive reducer; linking number zero alone does not give factorisation (Whitehead link), so the cross-coupling product runs over non-split pairs.",
    },
    {
      kind: "status",
      body: "Numerical checks: Mechanism 1 against `c_k_beta_decay_witness.py`; Mechanism 2 (factorisation for two split braids in a higher-rank Hecke algebra) against [`probe_inter_knot_decoupling.py`](../../../computations/probe_inter_knot_decoupling.py), witness `inter-knot-decoupling.witness.json`.",
      date: "2026-12-07",
    },
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probe_inter_knot_decoupling.py",
    witness: [
      "computations/c-k-beta-decay-bound.witness.json",
      "computations/inter-knot-decoupling.witness.json",
    ],
    status: "experimental",
  },
});
