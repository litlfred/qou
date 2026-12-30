import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:m004-angle-structure-symmetric-optimum",
  title: "The figure-eight angle-structure polytope: two coordinate symmetries, a line of fixed points, and the regular point as the unique max-min point on it",
  lean: { ref: "qou:QOU.Knot.M004AngleStructure.symmetric_optimum_every_item",
    validation: "not_checked",
  },
  uses: ["thm:figure-eight-complement"],
  cites: ["rivin1994", "futer-gueritaud-angled", "garoufalidis2012"],
  proofs: ["prf:m004-angle-structure-symmetric-optimum"],
  tags: ["angle-structures", "casson-rivin", "figure-eight", "ideal-tetrahedron", "symmetry", "linear-programming"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "symmetric_optimum_every_item now also states that the two permutations are commuting involutions, the relation between the edge and tetrahedron equations, and the bijection of the affine set with R^3. Issue #21249." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Knot.M004AngleStructure.symmetric_optimum_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/M004AngleStructure.lean, no sorry and no axiom (the word sorry occurs only in the module docstring). Part 1 is GA.sigma, GA.tau, Positive.sigma, Positive.tau; part 2 is fixed_iff_line (named by lean.ref), GA_on_line and fixed_positive_iff; part 3 is minAngleOnLine_regular, regular_maximises_on_fixed_locus and regular_unique_on_fixed_locus (with minAngleOnLine_lt_of_ne); the regular point is GA_regular, Positive_regular, Fixed_regular. The module docstring's further claim that the regular point is a max-min optimum on the whole polytope rests on a separate symmetric-maximiser theorem and is not stated here." },
  ],
});
