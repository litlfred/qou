import { definition } from "../../schema/builders";

export default definition({
  label: "def:bent-process",
  title: "Bent process",
  lean: {
    ref: "qou:MathlibExt.InternalEndFrobenius.name",
    validation: "leanok",
  },
  tags: ["category-theory", "ribbon", "pair-production", "pre-transcription"],
  defines: ["bent-process"],
  uses: ["meqou-foundations:sec:rigid-monoidal"],
  cites: ["abramsky-coecke2004"],
});
