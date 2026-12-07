import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-ratio-observable",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Statement wording (owner card 2026-12-07, 'Draft all fixes as PRs'): the modelling postulate the proof rests on is now stated in the statement, and 'emerges'/'predicts'/'governs' wording that presented it as derived is dropped." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration trace_ratio_observable proves that the product of squared ratios over $i \\le A$ reduces to the product over $i \\le p$ when the factors agree for $i > p$; the proportionality to $|\\mathcal{M}_q|^2$ is not formalised." },
  ],
  title:
    "The physical observable: ratio of Markov-traced generator volumes",
  tags: [
    "markov-trace",
    "observable",
    "matrix-element",
    "half-life",
    "generator-volume",
    "ratio",
  ],
  lean: { ref: "qou:QOU.Archimedean.trace_ratio_observable",
    validation: "not_checked",
  },
  uses: ["thm:markov-trace-factorization"],
  examples: [
    "ex:hadron-half-life-verification",
    "rem:hadron-half-life-regimes",
    "ex:half-life-shell-worked",
    "ex:tritium-decay-knot-equation",
    "ex:nitrogen-14-threading",
    "ex:terminal-resolution-cz",
  ],
});
