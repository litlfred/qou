import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:a-polynomial-of-figure-eight-from-gluing",
  title: "The $A$-polynomial of the figure-eight knot from two gluing equations",
  lean: { ref: "qou:QOU.Mass.FourOneAPolynomialFromGluing.A41_vanishes_of_nz_gluing_lift" },
  proofs: ["prf:a-polynomial-of-figure-eight-from-gluing"],
  uses: ["thm:figure-eight-complement", "cor:figure-eight-bloch-class", "prop:figure-eight-leading-complex-volume", "meqou-standard-model:rem:vol41-from-connector"],
  tags: ["a-polynomial", "gluing-equations", "figure-eight", "classical"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 2). Lean: (a) A41_vanishes_of_nz_gluing_lift, by an explicit polynomial certificate; (b) A41_pm_vanishes_of_nz_gluing; (c) A41_at_M_one, A41_at_M_neg_one, A41_amphichiral_L, A41_amphichiral_M. The proof on the page is shorter than the Lean proof and (a) does not need that the ring is an integral domain. The cusp expansion in the commentary is not in Lean. The polynomial also equals the q = 1 value of the operator in AJFigureEight (A41_eq_AJ)." },
  ],
});
