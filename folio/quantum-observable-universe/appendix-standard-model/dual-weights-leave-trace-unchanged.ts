import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dual-weights-leave-trace-unchanged",
  title: "On three strands, replacing every Cartan weight by its dual leaves the weighted trace of every braid word unchanged, sector by sector",
  lean: { ref: "qou:QOU.StandardModel.AntiparticleDualWeightTrace.trace_dual_weight" },
  uses: ["def:antiparticle", "def:sector-labelled-mass"],
  tags: ["antiparticle", "weighted-trace", "charge-conjugation"],
  proofs: ["prf:dual-weights-leave-trace-unchanged"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers AntiparticleDualWeightTrace. Commutative ring with q * q^{-1} = 1. Sorry-free, no measured value." },
  ],
});
