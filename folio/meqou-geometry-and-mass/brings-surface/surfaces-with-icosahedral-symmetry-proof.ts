import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surfaces-with-icosahedral-symmetry",
  of: "prop:surfaces-with-icosahedral-symmetry",
  title: "Proof: Surfaces with icosahedral symmetry",
  uses: ["prop:surfaces-with-icosahedral-symmetry"],
  lean: { ref: "qou:QOU.BringsSurface.A5LeastHyperbolicChi.chi_le_neg_six_of_A5_map" },
});
