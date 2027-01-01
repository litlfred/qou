import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-trefoil-cyclotomic-expansion",
  title: "The Rosso–Jones sum of the trefoil is Habiro's cyclotomic sum",
  lean: { ref: "qou:QCalculus.HabiroTrefoilUniversal.cleared",
    validation: "not_checked",
  },
  uses: ["prop:habiro-coloured-jones-root-value", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion"],
  cites: ["rosso-jones1993", "habiro2008"],
  proofs: ["prf:habiro-trefoil-cyclotomic-expansion"],
  tags: ["habiro-ring", "cyclotomic-expansion", "coloured-jones", "trefoil", "creative-telescoping", "q-difference-equation", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Modules: lean/QCalculus/HabiroTrefoil.lean and lean/QCalculus/HabiroTrefoilUniversal.lean, no sorry and no axiom. Part 1 is QCalculus.HabiroTrefoilUniversal.cleared (named by lean.ref: the identity with no hypothesis on the unit), from cleared_of_field, numer_map, rhs_map and cleared_universal. Part 2 is QCalculus.HabiroTrefoilUniversal.rossoJones_eq_habiroSum, from rjNumer_eq and bal_one_mul_qIntU; its form over a field is coloredJonesTrefoil_eq_coloredJonesAt'. The proof's first step is QCalculus.HabiroTrefoil.coloredJonesTrefoil_eq_coloredJonesAt (field, $w^4$ not a root of unity), from term_cert, sum_recurrence and habiro_recurrence. The recurrence of the Rosso–Jones sum is QOU.BraidKnot.AJTrefoil.trefoilOperator_annihilates (lean/BraidKnotOctonion/AJTrefoilAnnihilation.lean), which has no paper block of its own. The remark on the Habiro element is QCalculus.HabiroTrefoil.evalRoot_trefoil_coloredJones. The creative-telescoping certificate identity was checked symbolically for $n = 0, \\dots, 4$ while writing this block, in addition to the Lean proof for all $n$." },
  ],
});
