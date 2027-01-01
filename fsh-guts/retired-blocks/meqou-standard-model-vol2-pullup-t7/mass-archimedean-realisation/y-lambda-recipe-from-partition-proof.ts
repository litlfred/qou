import { proof } from "../../schema/builders";

export default proof({
  label: "prf:y-lambda-recipe-from-partition",
  title: "Proof of the recipe $\\lambda \\mapsto y_\\lambda(q)$ over $\\mathbb{Q}(q)$",
  uses: [
    "prop:y-lambda-recipe-from-partition",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:prop:hecke-wedderburn-trace-normalisation",
    "meqou-geometry-and-mass:prop:markov-branching-three-term",
  ],
  cites: ["wenzl1988", "macdonald1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The weights of the Markov trace are proved in `QOU.SchurWeyl.MarkovWeights.markov_trace_eq_sum_schur`; the homogeneity step is in the same file." },
  ],
  citedSteps: [{ cite: "macdonald1995" }],
});
