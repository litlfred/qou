import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "Until 2026-12-23 the theorem was stated for a finite-dimensional algebra over a field, with the linear isomorphism and, for " +
        "symmetric $\\lambda$, the bimodule isomorphism; the twist by the Nakayama automorphism and uniqueness up to central units were " +
        "in a remark, cited or outlined. They are now items 2 to 5, proved over a commutative ring. The rigidity of $A^*$ and the " +
        "vanishing of the higher Ext groups, also in that remark, are the separate theorem `thm:dual-rigid-bimodule`. Symmetry is needed " +
        "in item 1: a finite Hopf algebra is symmetric only when it is unimodular and $S^2$ is inner (Lorenz 2011); Sweedler's algebra is " +
        "Frobenius and not symmetric.",
    },
  ],
  label: "thm:aether-self-duality",
  renamedFrom: ["thm:substrate-self-duality"],
  title: "Self-duality of the algebraic layer",
  proofs: ["prf:aether-self-duality"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.aether_self_duality",
    validation: "not_checked",
  },
  uses: ["def:frobenius-pairing"],
  cites: ["kock2004", "lorenz2011"],
  tags: ["self-duality", "frobenius", "nakayama-automorphism"],
});
