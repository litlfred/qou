import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electroweak-tree-prefactor-is-not-bar-invariant",
  of: "prop:electroweak-tree-prefactor-is-not-bar-invariant",
  title: "Proof of the electroweak and electromagnetic tree terms pick up q squared under the bar involution, so the factor q needs a bar breaking source, and only one genus affine counting rule fits both sectors",
  lean: { ref: "qou:QOU.StandardModel.EwVevGaps.ewTreeR_bar" },
  uses: ["prop:electroweak-tree-prefactor-is-not-bar-invariant"],
});
