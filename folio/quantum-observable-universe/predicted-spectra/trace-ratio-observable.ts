import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:trace-ratio-observable",
  renamedFrom: ["prop:trace-ratio-observable"],
  tracking: ["qou-tr27"],
  authorNotes: [
    { kind: "status", date: "2026-12-14", body: "Restated as a conjecture (owner card 2026-12-14, verbatim \"PR: both\"; result-completeness standing rule 2026-12-11), tracked by qou-tr27. The statement is a modelling postulate (|M_q|^2 proportional to the generator-volume ratio), which no proof derives. The exact part, that factors i > p cancel between parent and daughter, is kept in rem:trace-ratio-observable-argument and is what the Lean trace_ratio_observable_of_local proves." },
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
  lean: { ref: "qou:QOU.Archimedean.trace_ratio_observable_of_local",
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
