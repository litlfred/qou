import { definition } from "../../schema/builders";

export default definition({
  label: "def:graded-dualizing-complexes",
  defines: ["balanced-dualizing-complex", "auslander-condition"],
  title: "Balanced, rigid, Auslander and Macaulay dualizing complexes",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.BalancedDualizingComplex",
    validation: "not_checked",
  },
  uses: ["def:rigid-dualizing-complex"],
  cites: ["yekutieli-zhang1999-auslander-dualizing"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "Definitions 1.1, 2.1, 2.24, 3.1 and 4.2 of Yekutieli and Zhang 1999, for graded algebras over a commutative ring where " +
        "this makes sense. In Lean they are `BiCpx.IsDualizing`, `BiCpx.IsAuslander`, `BiCpx.IsMacaulayLeft`, `IsRigid` and " +
        "`IsBalancedDualizing` in `MathlibExt/DGBimodule/`. A complex there is one module graded by pairs (cohomological degree, " +
        "internal degree) with a differential, and an isomorphism in the derived category is a chain of quasi-isomorphisms in " +
        "either direction. The ungraded case is the grading by the group with one element.",
    },
  ],
  tags: ["dualizing-complex", "derived-category", "graded-algebra"],
});
