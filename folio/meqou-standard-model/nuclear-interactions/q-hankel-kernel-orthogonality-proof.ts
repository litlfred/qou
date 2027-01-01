import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hankel-kernel-orthogonality",
  of: "prop:q-hankel-kernel-orthogonality",
  title: "Proof: Orthogonality and normalisation of the q-Hankel kernel",
  uses: ["prop:q-hankel-kernel-orthogonality"],
  lean: { ref: "qou:QOU.Core.QHankelInversionCut.winSmall_kernel_orthonormal" },
});
