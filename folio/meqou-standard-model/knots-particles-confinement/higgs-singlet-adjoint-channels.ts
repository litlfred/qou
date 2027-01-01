import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-singlet-adjoint-channels",
  title: "Singlet and adjoint channels of $V \\otimes V^{*}$: mirror parity and charge grading",
  lean: { ref: "qou:QOU.StandardModel.HiggsBraidedBundles.singlet_adjoint_channels", validation: "not_checked" },
  uses: ["def:higgs-boson", "prop:higgs-vacuum-residual-idempotent"],
  tags: ["categorical-higgs", "goldstone", "cup-cap", "charge-grading", "mirror"],
});
