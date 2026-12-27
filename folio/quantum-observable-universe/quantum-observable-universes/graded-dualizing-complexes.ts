import { definition } from "../../schema/builders";

export default definition({
  label: "def:graded-dualizing-complexes",
  defines: ["balanced-dualizing-complex", "auslander-condition", "perfect-in-each-degree"],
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
        "this makes sense. In Lean they are `BiCpx.IsDualizing`, `BiCpx.IsAuslander`, `BiCpx.IsMacaulayLeft`, `IsRigid`, " +
        "`IsBalancedDualizing` and, for item 6, `IsPerfect` in `MathlibExt/DGBimodule/`. A complex there is one module graded by pairs (cohomological degree, " +
        "internal degree) with a differential, and an isomorphism in the derived category is a chain of quasi-isomorphisms in " +
        "either direction. The ungraded case is the grading by the group with one element. " +
        "`IsPerfect` asks for an $R$-linear homotopy from the identity to a map whose image on each part lies in a finitely generated " +
        "submodule, which for a bounded complex of projective modules is the same as item 6. `HasGKdim` compares the growth with the " +
        "integer $d$ by powers of natural numbers, so it needs no logarithm.",
    },
  ],
  tags: ["dualizing-complex", "derived-category", "graded-algebra"],
});
