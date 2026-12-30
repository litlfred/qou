import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pivotal-structures-torsor",
  title: "Pivotal structures form a torsor under monoidal automorphisms of the identity",
  tags: ["category-theory", "pivotal", "torsor", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0PivotalTorsor.pivotal_structures_torsor",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "meqou-annexes:rem:glossary-pivotal-category"],
  proofs: ["prf:pivotal-structures-torsor"],
  cites: ["egno2015", "turaev1994"],
});
