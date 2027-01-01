import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strange-down-ratio-subword-scope",
  title: "A quark as a sum of subwords does not give the ratio either",
  lean: { ref: "qou:QOU.EightfoldWay.StrangeDownRatioSumOfWords.subwordMass_ratio_ne_target" },
  uses: ["prop:strange-down-ratio-no-word"],
  tags: ["eightfold-way", "strange-quark", "scope"],
});
