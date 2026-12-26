import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:string-tension-u-adic-order",
  title: "The string tension is an integer u-adic order: one per plaquette, eight in twist units for the fundamental",
  lean: { ref: "qou:QOU.StandardModel.ColourStringTensionValuation.uadic_string_tension_eq_one" },
  uses: ["prop:colour-screening-triality"],
  tags: ["confinement", "wilson-loop", "area-law", "string-tension", "valuation"],
  proofs: ["prf:string-tension-u-adic-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourStringTensionValuation (epic qou-f2xg). Polynomials over a commutative ring; no logarithm, no length scale. Sorry-free, no measured value." },
  ],
});
