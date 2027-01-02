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
  uses: ["meqou-foundations:def:pilot-wave"],
  cites: ["abramsky-coecke2004"],
});
