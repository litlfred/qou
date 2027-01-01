import { proof } from "../../schema/builders";

export default proof({
  label: "prf:a-polynomial-of-figure-eight-from-gluing",
  of: "prop:a-polynomial-of-figure-eight-from-gluing",
  title: "Proof: The $A$-polynomial of the figure-eight knot from two gluing equations",
  uses: ["prop:a-polynomial-of-figure-eight-from-gluing"],
  lean: { ref: "qou:QOU.Mass.FourOneAPolynomialFromGluing.A41_vanishes_of_nz_gluing_lift" },
});
