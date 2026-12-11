import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-prime-matrix-specialisation-and-b3-nonconjugacy",
  title: "Integer braid matrices pass the Frobenius test; two braids of equal length are not conjugate",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.BraidPrimeFrobenius.braid_matrix_specialisation_and_nonconjugacy",
    validation: "leanok",
  },
  uses: [
    "prop:braid-prime-tests-are-frobenius-tests",
    "prop:stern-brocot-lawvere-cuts",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Promoted from rem:braid-prime-tests-interpretation (bean qou-rpjz). Lean is ring-first with no coordinate matrices: the 2x2 matrix algebra over a commutative ring R is presented as the quaternion algebra H[R, 0, 1, 1] (i^2 = i, j^2 = 1, ij + ji = j), with trace 2a + b and determinant (a + b)a - c(c + d) for a + bi + cj + dk. The identification with matrices, a + bi + cj + dk <-> [[a + b, c + d], [c, a]], is stated in the docstring and the proof, not in Lean. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["primality", "frobenius-test", "stern-brocot", "braid-group", "burau"],
});
