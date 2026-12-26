import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complex-volume-sign-fixes-only-product",
  of: "prop:complex-volume-sign-fixes-only-product",
  title: "Proof of the sign of the Chern–Simons term fixes only the product of the mirror bit and the square-root-of-minus-one bit, not either bit alone",
  lean: { ref: "qou:QOU.StandardModel.ComplexVolumeSign.readout_mirror_conj" },
  uses: ["prop:complex-volume-sign-fixes-only-product"],
});
