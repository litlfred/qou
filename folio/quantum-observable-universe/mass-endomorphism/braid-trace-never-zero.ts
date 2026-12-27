import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-trace-never-zero",
  title: "The trace and the mass of a braid are never zero",
  tags: ["mass", "markov-trace", "braid"],
  uses: ["def:mass-identity"],
  lean: { ref: "qou:QOU.Torsion.BraidTraceNeverZero.massClass_ne_zero" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "BraidKnotOctonion/BraidTraceNeverZero.lean: strandBraid_one (the crossing at q = 1 is a swap), hol_one (a word gives a permutation), trace_permOp (the trace counts fixed states), braidTrace_ne_zero, massClass_ne_zero. Literature: the value (-2)^(c-1) of the Jones polynomial at t = 1 is classical (V. Jones, 1985); the proof here is self-contained.",
    },
  ],
});
