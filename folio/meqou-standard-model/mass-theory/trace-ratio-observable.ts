import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-ratio-observable",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration trace_ratio_observable proves that the product of squared ratios over $i \\le A$ reduces to the product over $i \\le p$ when the factors agree for $i > p$; the cited trace_ratio_observable_of_local derives that agreement from locality of the volumes. The ratio is not the decay matrix element: exchanging parent and daughter inverts it, while a squared matrix element is symmetric (QOU/Nuclear/VolumeRatioReciprocity.lean, postulate_false; bean qou-tr27)." },
  ],
  title:
    "Cancellation in the ratio of parent and daughter Markov traces",
  tags: [
    "markov-trace",
    "half-life",
    "generator-volume",
    "ratio",
  ],
  lean: { ref: "qou:QOU.Archimedean.trace_ratio_observable_of_local",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
  examples: [
    "meqou-empirics:ex:hadron-half-life-verification",
    "meqou-empirics:rem:hadron-half-life-regimes",
    "meqou-empirics:ex:half-life-shell-worked",
    "meqou-empirics:ex:tritium-decay-knot-equation",
    "meqou-empirics:ex:nitrogen-14-threading",
    "meqou-empirics:ex:terminal-resolution-cz",
  ],
});
