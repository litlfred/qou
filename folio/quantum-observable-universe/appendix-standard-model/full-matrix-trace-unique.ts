import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:full-matrix-trace-unique",
  title: "A tracial functional on a full matrix algebra is a multiple of the trace, and a diagonally twisted trace is tracial only when the twist is scalar",
  lean: { ref: "qou:QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace" },
  uses: ["prop:annular-label-universal-trace"],
  tags: ["trace", "matrix-algebra", "open-strand"],
  proofs: ["prf:full-matrix-trace-unique"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers OpenStrandTraceUniqueness. Commutative ring. The premise that a generation weight is tracial on the whole open-strand algebra is not proved. Sorry-free, no measured value." },
  ],
});
