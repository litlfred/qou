import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "Rigid dualizing complexes are given in Lean by `IsRigidDualizing` (`MathlibExt/QuantumKoszul/RigidComplex.lean`), which states " +
        "the three conditions of the definition for a bimodule in degree $-d$ by groups $\\mathrm{Ext}^i$ and homomorphisms. Finite " +
        "global dimension of $R$ is the hypothesis `∃ n, ∀ Y : ModuleCat R, HasProjectiveDimensionLT Y n`.",
    },
  ],
  label: "thm:rigid-dualizing-examples",
  title: "Two rigid dualizing complexes over a commutative ring",
  proofs: ["prf:rigid-dualizing-examples"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.rigid_dualizing_examples",
    validation: "not_checked",
  },
  uses: ["def:rigid-dualizing-complex", "thm:rigid-dualizing-oq-su2", "thm:dual-rigid-bimodule"],
  tags: ["dualizing-complex", "quantum-group", "frobenius"],
});
