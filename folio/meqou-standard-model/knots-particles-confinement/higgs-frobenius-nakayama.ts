import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-frobenius-nakayama",
  title: "The Frobenius algebra $V \\otimes V^{*}$ and its Nakayama twist",
  lean: { ref: "qou:QOU.StandardModel.HiggsBraidedBundles.frobenius_nakayama", validation: "not_checked" },
  uses: ["prop:higgs-singlet-adjoint-channels"],
  tags: ["categorical-higgs", "frobenius", "nakayama", "quantum-trace", "goldstone"],
});
