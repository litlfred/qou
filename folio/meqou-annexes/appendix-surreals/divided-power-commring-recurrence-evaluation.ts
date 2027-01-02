import { remark } from "../../schema/builders";

export default remark({
  label: "rem:divided-power-commring-recurrence-evaluation",
  title:
    "Computational consequence of commutative-ring divided-power recurrences: " +
    "exact integer ladders versus transcendental series evaluation",
  lean: { ref: "qou:QOU.Transcendental.AppendixSurreals.DividedPowerLadderEvaluation.divided_power_ladder_every_item" },
  tags: [
    "surreals",
    "commutative-ring",
    "divided-powers",
    "constructivist",
    "computation",
  ],
  interprets: "meqou-geometry-and-mass:thm:dp-cluster-and-recurrence-bridges",
  uses: [
    "meqou-geometry-and-mass:thm:dp-cluster-and-recurrence-bridges",
    "meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants",
  ],
  cites: ["berthelot1974", "habiro2008"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxc. Lean: QCalculus/DividedPowerLadders.lean (over every commutative ring) and QOU/Transcendental/AppendixSurreals/DividedPowerLadderEvaluation.lean. Corrected: item 1 had the recurrence of the coefficients 1/(p;p)_n with the identity of p^n/(p;p)_n, which is the one the evaluator uses; item 2 lacked the factor p^n; item 3 named the partial sums of q^(-j)/[j+1], but the recurrence, the closed tail and the benchmark are those of [j+1]/[2]^j. The benchmark factors are measurements and are not part of the theorem." },
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Companion compute substrate: tools/qou-substrate/python/qou_substrate/divided_power.py, computations/_divided_power_commring.py, downstream wiring in computations/_phi_q_util.py and computations/mtower_colour_fidelity.py, and benchmark witness computations/probes/divided-power-commring-speedup-probe.witness.json (35/35 assertions, 0 float64, 80-dps parity; PR #10829).",
    },
  ],
});
