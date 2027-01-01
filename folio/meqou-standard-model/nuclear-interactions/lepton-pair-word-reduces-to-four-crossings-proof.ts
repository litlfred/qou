import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-pair-word-reduces-to-four-crossings",
  of: "prop:lepton-pair-word-reduces-to-four-crossings",
  title: "Proof: The five-vertex word of a lepton pair is a braid with four crossings",
  uses: ["prop:lepton-pair-word-reduces-to-four-crossings"],
  lean: { ref: "qou:QOU.QBeta.GammaGammaPairReduction.cancellation_count" },
});
