import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "Van den Bergh, Existence theorems for dualizing complexes over non-commutative graded and filtered rings, Proposition 8.2 " +
        "(2), quoted by Yekutieli and Zhang 1999 as Proposition 4.8. The proof here does not use local duality or local cohomology " +
        "over the enveloping algebra, and it does not need the enveloping algebra to be noetherian. It uses only that $L$ is " +
        "noetherian on the left; the condition on $\\Gamma^{\\mathrm{op}} I$ is not used.",
    },
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "In Lean: `IsBalancedDualizing.isRigid` in `MathlibExt/DGBimodule/BalancedRigid.lean`. The chain of isomorphisms is " +
        "`homOuter_qiso_of`.",
    },
  ],
  label: "thm:balanced-dualizing-rigid",
  title: "A balanced dualizing complex is rigid",
  proofs: ["prf:balanced-dualizing-rigid"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.balanced_dualizing_rigid",
    validation: "not_checked",
  },
  uses: ["def:graded-dualizing-complexes"],
  cites: ["yekutieli-zhang1999-auslander-dualizing"],
  tags: ["dualizing-complex", "graded-algebra"],
});
