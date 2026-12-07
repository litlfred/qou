import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-chain-convergence-mechanisms",
  interprets: "prop:q-beta-categorical-precision-ladder",
  lean: {
    ref: "qou:QOU.BraidKnot.categorical_chain_convergence_mechanisms",
    validation: "not_checked",
  },
  title:
    "Convergence of $\\mathfrak{Q}_\\beta^{\\text{cat}}$'s infinite product: per-knot c(K) brane-tower bound + inter-knot locality for split pairs (Habiro-ring interpretation)",
  uses: [
    "prop:q-beta-categorical-precision-ladder",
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
