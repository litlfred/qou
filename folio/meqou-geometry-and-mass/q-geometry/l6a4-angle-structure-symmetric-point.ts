import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:l6a4-angle-structure-symmetric-point",
  title: "The Borromean-rings angle-structure system: three coordinate symmetries with a unique fixed feasible point, angles $(1/4, 1/4, 1/2)$ in every tetrahedron",
  lean: { ref: "qou:QOU.Knot.L6a4AngleStructure.symmetric_point_exists_unique",
    validation: "not_checked",
  },
  cites: ["thurston1978", "rivin1994", "futer-gueritaud-angled", "garoufalidis2012"],
  proofs: ["prf:l6a4-angle-structure-symmetric-point"],
  tags: ["angle-structures", "borromean-rings", "ideal-octahedron", "ideal-tetrahedron", "symmetry", "linear-programming"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/L6a4AngleStructure.lean, no sorry and no axiom. Part 1 is GA.gen0, GA.gen1, GA.gen2; part 2 is fixed_orbitA and fixed_orbitB; part 3 is unique_symmetric_point; part 4 is GA_regularOctahedron and Fixed_regularOctahedron; symmetric_point_exists_unique (named by lean.ref) packages parts 3 and 4. The Lean indexes points by Nat -> R; coordinates past 23 occur in no equation and are fixed by every generator, so the statement over R^24 is the same. The order 16 of the generated group and the orbit sizes were checked by a separate finite computation and are not part of the Lean." },
  ],
});
