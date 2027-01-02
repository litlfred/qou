import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-pair-production",
  title: "Pair production",
  lean: {
    ref: "qou:MathlibExt.PairProduction.pairOf",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  defines: ["categorical-pair-production"],
  uses: ["def:bent-process"],
  cites: ["abramsky-coecke2004"],
});
