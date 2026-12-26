import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-parity-counts-components",
  of: "prop:writhe-parity-counts-components",
  title: "Proof of the parity of a braid word's writhe is the sign of its permutation, so it counts the components of the closure",
  lean: { ref: "qou:QOU.AlphaEM.WrithePerm.sign_wordPerm" },
  uses: ["prop:writhe-parity-counts-components"],
});
