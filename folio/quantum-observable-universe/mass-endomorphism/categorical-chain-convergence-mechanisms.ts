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
    { kind: "status", date: "2026-12-07", body: "Reclassified from proposition to remark (owner approved, group B pass 2): Mechanism 1 rests on conj:archimedean-remainder-exponential-decay (now in uses[]), and Mechanism 2 claimed that linking number zero makes the trace factorise, which is false (Whitehead link). Mechanism 2 now states factorisation for split pairs, which follows from the split form of the recursive reducer, and the cross-coupling product runs over non-split pairs. The status note below that calls the mechanisms verified predates this." },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner: fix issues): Mechanism 1 opened \"Per the [exponential decay of the archimedean brane-tower truncation remainder](#conj:archimedean-remainder-exponential-decay), the truncation residual at depth $N$ satisfies:\"; the dependence is now stated as the conditional banner at the start of the block.",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): from [$\\mathfrak{Q}_\\beta$ categorical-derivation precision ladder](#prop:q-beta-categorical-precision-ladder)" },
    {
      kind: "status",
      body: "**Verified.** The two convergence mechanisms have distinct empirical signatures that guarantee finite-precision predictions from the formal infinite sum:\n\n1. **c(K) bound (Mechanism 1):** validated by `c_k_beta_decay_witness.py` — each rung's residual sits well within the ceiling.\n2. **Linking-number locality (Mechanism 2):** factorisation for two unlinked braids in a higher-rank Hecke algebra is directly confirmed by the empirical test in [`probe_inter_knot_decoupling.py`](../../../computations/probe_inter_knot_decoupling.py), yielding `inter-knot-decoupling.witness.json`.",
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
