import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-trace-never-zero",
  title: "The trace and the mass of a braid are never zero",
  tags: ["mass", "markov-trace", "braid", "root-of-unity"],
  cites: ["jones1985"],
  uses: ["def:mass-identity"],
  lean: { ref: "qou:QOU.Torsion.BraidTraceNeverZero.braid_trace_never_zero_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Torsion.BraidTraceNeverZero.braid_trace_never_zero_every_item (BraidKnotOctonion/BraidTraceNeverZeroEveryItem.lean); before, it named massClass_ne_zero only. New in Lean: the ring Z[q, 1/q, 1/(1+q^2)] maps to every commutative ring with a root of x^2 - x + 1, for example to Z/7, so no mass and no trace is zero over it. Axioms propext, Classical.choice, Quot.sound at most. Issue #21388." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) BraidKnotOctonion/BraidTraceNeverZero.lean: signTrace (the representation sigma -> -1/q is a Markov trace), braidTrace_eq_signRep (it is the trace of the mass when q^2 - q + 1 = 0, by markovTrace_unique), massClass_eq_one (part 1), massClass_ne_zero and braidTrace_ne_zero (part 2). Literature: V_L(e^{2 pi i/3}) = 1 is in Jones 1985; the proof here is self-contained.",
    },
  ],
});
