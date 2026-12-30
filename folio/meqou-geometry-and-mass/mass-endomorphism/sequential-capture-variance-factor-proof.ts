import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sequential-capture-variance-factor",
  title: "Proof of the variance factor of sequential capture",
  uses: [
    "prop:sequential-capture-variance-factor",
    "prop:markov-trace-recursive-reducer",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Lean: `QOU.SequentialCapture.towerTr_mul_of_variance_zero` (item 2). The A = 3 and A = 4 divisibility " +
        "checks in the application section are exact computations in Q[h, z] recorded in the statement; this " +
        "block proves items 1-3 and the divisibility step that turns item 3 into the factor V.",
    },
  ],
  lean: { ref: "qou:QOU.SequentialCapture.sequential_capture_every_item" },
});
