import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chain-cumulants-no-surface-term",
  of: "prop:chain-cumulants-no-surface-term",
  title: "Proof: The cumulants of a chain of crossings have no surface term",
  uses: ["prop:chain-cumulants-no-surface-term"],
  lean: { ref: "qou:QOU.Nuclear.TransferMatrixNoSurfaceTerm.cumulantSum_affine" },
});
