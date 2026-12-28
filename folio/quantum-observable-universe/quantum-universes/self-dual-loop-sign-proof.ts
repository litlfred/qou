import { proof } from "../../schema/builders";

export default proof({
  label: "prf:self-dual-loop-sign",
  title: "Proof of the self-dual loop sign",
  lean: { ref: "qou:QOU.PreTranscription.T2SelfDualLoopSign.self_dual_loop_every_item" },
  uses: ["prop:self-dual-loop-sign"],
});
