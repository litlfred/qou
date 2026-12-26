import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-screening-triality",
  title: "Triality is conserved under gluon dressing, so the fundamental string cannot break while the adjoint string can",
  lean: { ref: "qou:QOU.StandardModel.ColourScreeningTriality.fundamental_never_screened" },
  uses: ["prop:wilson-loop-central-idempotent-area-law"],
  tags: ["confinement", "wilson-loop", "area-law", "triality", "screening"],
  proofs: ["prf:colour-screening-triality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourScreeningTriality (epic qou-f2xg). Integer weight lattice and ZMod 3; the bounds over an ordered ring. Fusion channels are given by a necessary root-lattice condition. Sorry-free, no measured value." },
  ],
});
