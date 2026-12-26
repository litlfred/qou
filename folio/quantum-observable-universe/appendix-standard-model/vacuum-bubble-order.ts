import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-bubble-order",
  title: "Vacuum bubbles do not touch the leading order of the Wilson-loop expectation",
  lean: { ref: "qou:QOU.StandardModel.ColourVacuumBubbleOrder.coeff_div_eq_low" },
  uses: ["prop:strong-coupling-series-order"],
  cites: ["osterwalder-seiler1978"],
  tags: ["confinement", "wilson-loop", "area-law", "power-series", "vacuum-bubbles"],
  proofs: ["prf:vacuum-bubble-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourVacuumBubbleOrder (epic qou-f2xg). Formal power series over a commutative ring; no cluster expansion. Sorry-free, no measured value." },
  ],
});
