import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:metastable-mean-exit-time",
  title: "Metastable mean exit time of a reversible chain",
  lean: { ref: "qou:MathlibExt.ReversibleChain.mean_exit_time",
    validation: "not_checked",
  },
  cites: ["bovier-eckhoff-gayrard-klein2002"],
  proofs: ["prf:metastable-mean-exit-time"],
  tags: ["metastability", "reversible-markov-chain", "potential-theory", "capacity", "ordered-field"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Modules: lean/MathlibExt/MetastableExitTime.lean, MetastableExitCounterexample.lean (base lean/MathlibExt/ReversibleChainPotential.lean), no sorry and no axiom. The statement is mean_exit_time (lean.ref), through valley_bounds and the identity mul_meanTime of ReversibleChainPotential. The counterexample is MathlibExt.ReversibleChain.Counterexample.ten_mul_escape_mul_meanTime (10 e w = 11 for the three-state chain with weights t, 10t, 10; an algebraic identity for t > 0, and trans t is a stochastic matrix for 10t <= 1) and eigenvalue_gap. Base ring: the Lean asks for a linearly ordered commutative ring that is Artinian; such a ring is a domain, hence an ordered field. The low-spectrum companion, Theorem 1.3 (ii), (iii) of bovier-eckhoff-gayrard-klein2002, is MathlibExt.ReversibleChain.IsEigenbasis.low_spectrum (MetastableEigenvalue.lean) and is not stated here. Other companions not stated here: exponential_law (MetastableExponentialLaw.lean), exists_saddle, saddle_mean_time (MetastableSaddle.lean), exists_eigenvalue_near, eigenvector_near." },
  ],
});
