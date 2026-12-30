import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:interacting-quantum-pressure",
  defines: ["interacting-quantum-partition-function"],
  lean: {
    ref: "qou:QOU.Information.InteractingQuantumPressure.pressure_every_item",
    validation: "not_checked",
  },
  title: "The interacting quantum partition function and the exact one-site link to the field-sum pressure",
  uses: [
    "def:quantum-pressure",
    "prop:field-sum-quantum-pressure",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  cites: ["widom1963", "dorfler-bullo2013"],
  tags: ["quantum-pressure", "fluid-dynamics", "partition-function", "divided-powers", "schur-complement", "insertion"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Information.InteractingQuantumPressure.pressure_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21251." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Owner request 2026-12-07 (thread \"Build an interacting quantum partition function\"; " +
        "owner tapped \"PR with Lean and a new prose block\"): give def:quantum-pressure a Z_q that " +
        "carries the pair energy JᵀGJ of prop:field-sum-quantum-pressure, and link the thermodynamic " +
        "pressure to the field-sum pressure without the Gaussian hypothesis. Proved sorry-free in " +
        "`QOU/Information/InteractingQuantumPressure.lean`: (a) `boltz_add`, `boltz_sum`, " +
        "`pairEnergy_eq_dot`; (b) `interactingZ_free`, `interactingZ_free_eq_partitionZ`, `pairZ_zero`; " +
        "(c) `pairEnergy_add_single`, `pairEnergy_of_solve`; (d) `insertion_energy`, `insertion_boltz`, " +
        "`interactingZ_step`. Axioms: propext, Classical.choice, Quot.sound. The logarithm and the " +
        "volume derivative are archimedean and are not formalised here.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Ring-first restatement for the pre-transcription strangler (thread \"Unblock " +
        "strangler-blocked stale drafts\"; coordinator relay of the standing pick, card option " +
        "\"Restate in rings, note any narrowing\"). The propagator is a kernel V → V → R, not a " +
        "Matrix; (c) takes the solve and left-inverse relations entrywise; (d) takes the region " +
        "block as an additive, scalar-commuting, self-adjoint operator on sources with a left " +
        "inverse, in place of a symmetric matrix with a left inverse. Every symmetric matrix with a " +
        "left inverse gives such an operator, so nothing is lost; `boltz_sum` takes DecidableEq " +
        "instead of `classical`, and the trace is additive (H →+ R) to match def:quantum-pressure.",
    },
  ],
});
