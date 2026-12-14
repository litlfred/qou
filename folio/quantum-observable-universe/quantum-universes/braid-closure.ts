import { definition } from "../../schema/builders";

export default definition({
  label: "def:braid-closure",
  title: "Braid closure as a categorical trace",
  tags: ["category-theory", "braid", "trace", "pre-transcription"],
  defines: ["braid-closure"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0BraidClosureMarkov.braidClosure",
    validation: "not_checked",
  },
  uses: ["def:categorical-trace", "def:rigid-monoidal-category"],
  cites: ["alexander1923", "joyal1993", "kassel1995", "turaev1994"],
});
