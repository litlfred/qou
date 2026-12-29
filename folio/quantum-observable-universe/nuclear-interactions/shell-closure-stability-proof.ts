import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-closure-stability",
  title: "Proof of Shell closure stability: monotone stability index and tight dual blocks at closures",
  uses: ["prop:shell-closure-stability", "prop:confinement-sdp", "prop:block-split-dual-lift"],
  lean: { ref: "qou:QOU.BraidKnot.shell_closure_stability_statement" },
});
