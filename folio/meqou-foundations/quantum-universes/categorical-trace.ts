import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-trace",
  title: "Categorical trace and dimension",
  tags: ["category-theory", "pivotal", "trace", "pre-transcription"],
  defines: ["categorical-trace", "categorical-dimension"],
  lean: {
    ref: "qou:MathlibExt.qTrRight",
    validation: "not_checked",
    mathlibLinks: ["CategoryTheory.ExactPairing", "CategoryTheory.HasRightDual"],
  },
  uses: ["def:rigid-monoidal-category", "def:snake-identity", "meqou-annexes:rem:glossary-pivotal-category", "prop:vacuum-monoid"],
  cites: ["turaev1994", "egno2015", "kassel1995"],
});
