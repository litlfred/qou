import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sharp-quartic-anisotropy-a4-hyperplane",
  of: "prop:sharp-quartic-anisotropy-a4-hyperplane",
  title: "Proof of on the zero-sum hyperplane in five variables the quartic power sum lies between seven-thirtieths and thirteen-twentieths of the squared norm squared, both sharp",
  lean: { ref: "qou:QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge.a4_star_ten_nn_moments_and_quartic_casimir_lock" },
  uses: ["prop:sharp-quartic-anisotropy-a4-hyperplane"],
});
