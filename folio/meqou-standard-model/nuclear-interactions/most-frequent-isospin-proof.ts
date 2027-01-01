import { proof } from "../../schema/builders";

export default proof({
  label: "prf:most-frequent-isospin",
  of: "prop:most-frequent-isospin",
  title: "Proof: The most frequent isospin in $(\\mathbb{C}^2)^{\\otimes n}$",
  uses: ["prop:most-frequent-isospin"],
  lean: { ref: "qou:QOU.Nuclear.IsospinGroundBlock.twoRowMult_step_lt_iff" },
});
