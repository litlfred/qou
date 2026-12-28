import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-candidates-fail-self-conjugacy-tests",
  of: "prop:higgs-candidates-fail-self-conjugacy-tests",
  title: "Proof of neither Higgs candidate word passes both the two component test and the zero linking sum test, and even two strand torus words change linking sum under the mirror",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPSymmetryTypes.torus_mirror_changes_linkSum" },
  uses: ["prop:higgs-candidates-fail-self-conjugacy-tests"],
});
