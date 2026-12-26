import { proof } from "../../schema/builders";

export default proof({
  label: "prf:young-content-asymmetry-energy",
  of: "prop:young-content-asymmetry-energy",
  title: "Proof: The content sum of a two- or four-row Young shape grows with $(N - Z)^2$ and a linear Wigner term",
  uses: ["prop:young-content-asymmetry-energy"],
  lean: { ref: "qou:QOU.Nuclear.TetrahedralAlphaSimplexCoordination.four_mul_quark_fourRow_spinPaired_content_diff_eq" },
});
