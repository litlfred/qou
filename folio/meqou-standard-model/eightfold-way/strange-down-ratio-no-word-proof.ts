import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strange-down-ratio-no-word",
  of: "prop:strange-down-ratio-no-word",
  title: "Proof that no single word gives the strange-to-down ratio",
  uses: ["prop:strange-down-ratio-no-word"],
  lean: { ref: "qou:QOU.EightfoldWay.StrangeDownRatioFromGenerationWords.no_ring_ratio_eq_target" },
});
