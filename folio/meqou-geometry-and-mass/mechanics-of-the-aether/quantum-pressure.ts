import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-pressure",
  defines: ["quantum-pressure"],
  title: "Quantum pressure",
  tags: [
    "pressure",
    "statistical-mechanics",
    "frobenius",
    "boundary",
    "q-anomaly",
  ],
  lean: { ref: "qou:QOU.Information.QuantumPressureWellFormed.partitionZ",
    validation: "not_checked",
  },
  uses: ["def:quantum-temperature", "meqou-foundations:thm:jones-markov-trace", "meqou-foundations:def:categorical-action", "def:quantum-volume"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Before the well-formed restatement (note below): no Lean declaration defined $P_q = -\\partial F_q/\\partial V_q$ in general. The Lean reference was the proposed boundary term of [the bulk/boundary remark](#rem:quantum-pressure-remark), an ansatz with a free parameter. The derivative form for the free knot gas is `QOU.Information.IdealGasSiteCounting.pV_eq_NT`." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Restated to be well formed (owner 2026-12-07, structural-gap thread): the trace is " +
        "now applied to algebra elements (tr_M of the summed Boltzmann elements), Conf_N(U), " +
        "the divided-power exponential and the volume derivative are defined. Ring level: " +
        "`QOU/Information/QuantumPressureWellFormed.lean` (`tracedFugacity_eq_sum`, " +
        "`partitionSum_traced`, `factorial_mul_partitionZ`, `partitionZ_scaling`), reusing " +
        "`QOU.Information.IdealGasSiteCounting`. Archimedean: `freeEnergy_eq`, `pV_eq_NT` in " +
        "`QOU/Transcendental/Information/IdealGasFreeEnergy.lean`. The boundary term of " +
        "`rem:quantum-pressure-remark` (Lean `QOU.Information.boundaryPressure`) is still a " +
        "parameterised formula: the pairing integral is not constructed. Previous text kept " +
        "in git history.",
    },
  ],
});
