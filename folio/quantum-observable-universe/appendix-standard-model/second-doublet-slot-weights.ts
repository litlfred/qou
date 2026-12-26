import { remark } from "../../schema/builders";

export default remark({
  label: "rem:second-doublet-slot-weights",
  title: "Second-doublet term types as Markov-trace weights: only w₃ + w₂₁ = 1 is derived",
  lean: { ref: "qou:QOU.StandardModel.Sm36SecondDoublet.slot_weights_sum" },
  uses: ["prop:higgs-chain-h-order"],
  tags: ["higgs", "second-doublet", "markov-trace", "named-premise"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers Sm36SecondDoublet (issue #14066). The Reading class SecondDoubletReading has no instance. Fraction-free: numerators and denominators are separate ring elements. Sorry-free, no measured value." },
  ],
});
