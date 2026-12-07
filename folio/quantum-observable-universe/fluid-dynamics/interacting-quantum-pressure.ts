import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:interacting-quantum-pressure",
  lean: {
    ref: "qou:QOU.Information.InteractingQuantumPressure.interactingZ_step",
    validation: "not_checked",
  },
  title: "The interacting quantum partition function and the exact one-site link to the field-sum pressure",
  uses: [
    "def:quantum-pressure",
    "prop:field-sum-quantum-pressure",
    "thm:jones-markov-trace",
  ],
  cites: ["widom1963", "dorfler-bullo2013"],
  tags: ["quantum-pressure", "fluid-dynamics", "partition-function", "divided-powers", "schur-complement", "insertion"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Owner request 2026-12-07 (thread \"Build an interacting quantum partition function\"; " +
        "owner tapped \"PR with Lean and a new prose block\"): give def:quantum-pressure a Z_q that " +
        "carries the pair energy JᵀGJ of prop:field-sum-quantum-pressure, and link the thermodynamic " +
        "pressure to the field-sum pressure without the Gaussian hypothesis. Proved sorry-free in " +
        "`QOU/Information/InteractingQuantumPressure.lean`: (a) `boltz_add`, `boltz_sum`, " +
        "`pairEnergy_eq_sum`; (b) `interactingZ_free`, `interactingZ_free_eq_partitionZ`, `pairZ_zero`; " +
        "(c) `pairEnergy_add_single`, `pairEnergy_of_solve`; (d) `insertion_energy`, `insertion_boltz`, " +
        "`interactingZ_step`. Axioms: propext, Classical.choice, Quot.sound. The logarithm and the " +
        "volume derivative are archimedean and are not formalised here.",
    },
  ],
});
