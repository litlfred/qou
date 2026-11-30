import { prose } from "../../schema/builders";

// §0.0 Overview and key results (owner, 2026-11-30: "0.0 should be overview
// and key results. Key results should be limited to a normal human consumable
// statement of what's in the paper like formulas for the mass of atoms and
// descriptions of their Dynamics through [knots] and algebra"). Each key
// result carries its status; wording from ACCURACY.md and the status blocks.
export default prose({
  label: "sec:introduction-overview-key-results",
  meta: { position: "opening" },
  uses: [
    "sec:introduction-philosophical-ramblings",
    "sec:introduction-physics",
    "sec:introduction-mathematics",
    "sec:chapter-overview",
  ],
});
