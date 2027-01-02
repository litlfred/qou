import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-chain-convergence-mechanisms",
  interprets: "prop:markov-trace-recursive-reducer",
  lean: {
    ref: "qou:QOU.BraidKnot.categorical_chain_convergence_mechanisms",
    validation: "not_checked",
  },
  title:
    "Inter-knot locality: the Markov trace factorises over split pairs",
  uses: [
    "prop:markov-trace-recursive-reducer",
  ],
  cites: [
    "jones1985",
  ],
  tags: [
    "linking-number",
    "locality",
    "split-link",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Re-scoped after the owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option: \"A Retire two, restate one (Recommended)\" (\"The per-braid tower and the remainder bound go to the Recycle Bin. The Borromean one becomes a proposition with the exact expansion. I show you the changed sentences before landing.\"). The remainder bound conj:archimedean-remainder-exponential-decay is in the Recycle Bin (fsh-guts/retired-blocks/nuclear-interactions/). Mechanism 1 (per-knot finite truncation), the combined factorisation of the Q_beta infinite product, the asymptotic-freedom reading and the Habiro-ring paragraph on F_k = 1 + c_k b^k hbar_q^{2k} rested on it and on the retired c_k ladder; they are removed, and the block now states only the split-pair factorisation and says what it does not give. Old wording: docs/audits/2027-01-01-backlog-r-card-restatements.md. The sibling Lean is unchanged apart from its docstrings: cKBound_geometric_decay remains true arithmetic; the Lean Mechanism 2 carries a factor z^k that the .md does not, which is a normalisation question left open.",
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
      "computations/inter-knot-decoupling.witness.json",
    ],
    status: "experimental",
  },
});
