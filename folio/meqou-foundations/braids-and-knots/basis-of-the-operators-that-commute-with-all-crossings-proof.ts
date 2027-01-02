import { proof } from "../../schema/builders";

export default proof({
  label: "prf:basis-of-the-operators-that-commute-with-all-crossings",
  of: "prop:basis-of-the-operators-that-commute-with-all-crossings",
  title: "Proof: A basis of the operators that commute with all crossings",
  uses: ["prop:basis-of-the-operators-that-commute-with-all-crossings", "prop:quantum-schur-weyl-duality"],
  lean: { ref: "qou:QOU.SchurWeyl.QSchurStandardBasis.qSchur_standard_basis" },
});
