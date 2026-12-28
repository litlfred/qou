import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:reversible-chain-potentials-capacities",
  title: "Symmetry of capacities for a reversible chain",
  lean: { ref: "qou:MathlibExt.ReversibleChain.capacity_symm",
    validation: "not_checked",
  },
  cites: ["bovier-eckhoff-gayrard-klein2002", "doyle-snell1984"],
  proofs: ["prf:reversible-chain-potentials-capacities"],
  tags: ["reversible-markov-chain", "potential-theory", "capacity", "green-identity", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/ReversibleChainPotential.lean, no sorry and no axiom. The identity is MathlibExt.ReversibleChain.capacity_symm (lean.ref); Green's identity is green. capacity_symm omits IsStrictOrderedRing and does not use IsChain: R needs only CommRing and LinearOrder (the order enters only through mu > 0 in IsReversible), and P is any matrix. Companions not stated in the block: IsPotential.unique, IsMeanTime.unique (irreducible stochastic P, IsChain), exists_isPotential, exists_isMeanTime (Artinian R), IsPotential.isLUB, IsMeanTime.isLUB (Archimedean R), mul_meanTime, potential_mul_escape_le, reversal, one_sub_potential_le, escape_pos. Notation e_J(x) matches thm:metastable-mean-exit-time (open PR 20522), whose Lean builds on this module." },
  ],
});
