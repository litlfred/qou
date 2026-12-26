import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mixed-cable-trace-defect",
  title: "Through the (2,1) mixed cable the trace of a glued pair factorises exactly when one piece is scalar, with an explicit defect",
  lean: { ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_multiplicative_iff" },
  uses: ["def:mass-identity"],
  tags: ["extensivity", "recoupling", "temperley-lieb", "named-choice"],
  proofs: ["prf:mixed-cable-trace-defect"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers N18MixedCableRecouplingDefect (namespace QOU.StandardModel.N18Recoupling). Any ring for part 1; commutative ring for parts 2 and 3, without zero divisors for part 4. Sorry-free, no measured value." },
  ],
});
