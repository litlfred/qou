import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-08",
      body:
        "The Lean proves the linear isomorphism $A \\cong A^*$ and, for symmetric $\\lambda$, that it is a bimodule map " +
        "(`QOU.FrobeniusSelfDuality.selfDual_bimodule`). The identification $A^* \\simeq \\omega_A^\\bullet$, the Serre-type duality " +
        "and uniqueness up to central units are in the remark, cited or outlined, not formalised. Symmetry is needed: " +
        "a finite Hopf algebra is symmetric only when it is unimodular and $S^2$ is inner (Lorenz 2011); Sweedler's algebra is Frobenius and not symmetric.",
    },
  ],
  label: "thm:aether-self-duality",
  renamedFrom: ["thm:substrate-self-duality"],
  title: "Self-duality of the algebraic layer",
  proofs: ["prf:aether-self-duality"],
  lean: { ref: "qou:QOU.FrobeniusSelfDuality.selfDual_bimodule",
    validation: "not_checked",
  },
  uses: ["def:rigid-dualizing-complex"],
  cites: ["yekutieli2015", "kock2004", "lorenz2011",
    "yekutieli2010", "yekutieli-zhang1999-auslander-dualizing",
  ],
  tags: ["self-duality", "frobenius", "dualizing-complex"],
});
