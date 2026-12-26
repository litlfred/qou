import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-area-law-trace-inputs",
  title: "Every input of the leading-order area law comes from the paper's sl₃ trace",
  lean: { ref: "qou:QOU.StandardModel.ColourAreaLawTraceInputs.balanced_antifund" },
  uses: ["prop:haar-link-integral-premise", "prop:plaquette-weight-twist-vs-qdim"],
  tags: ["confinement", "wilson-loop", "area-law", "quantum-dimension", "markov-trace"],
  proofs: ["prf:colour-area-law-trace-inputs"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourAreaLawTraceInputs (epic qou-f2xg). Hecke algebra over a commutative ring with q q⁻¹ = 1; 1 + q⁻² a unit for the two-strand projector. Sorry-free, no measured value." },
  ],
});
