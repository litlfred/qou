import { proof } from "../../schema/builders";

export default proof({
  label: "prf:time-decides-the-loop-value",
  of: "prop:time-decides-the-loop-value",
  title: "Proof: Time decides the loop value of a strand with two crossing eigenvalues",
  uses: ["prop:time-decides-the-loop-value", "thm:curl-is-twist", "prop:strand-dimension-duality", "prop:two-eigenvalue-strand"],
  lean: { ref: "qou:QOU.BraidKnot.RibbonTwoEigenvalueLoop.two_eigenvalue_loop" },
});
