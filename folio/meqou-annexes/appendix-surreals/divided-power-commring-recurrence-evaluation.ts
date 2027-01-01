import { remark } from "../../schema/builders";

export default remark({
  label: "rem:divided-power-commring-recurrence-evaluation",
  title:
    "Computational consequence of commutative-ring divided-power recurrences: " +
    "exact integer ladders versus transcendental series evaluation",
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
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Companion compute substrate: tools/qou-substrate/python/qou_substrate/divided_power.py, computations/_divided_power_commring.py, downstream wiring in computations/_phi_q_util.py and computations/mtower_colour_fidelity.py, and benchmark witness computations/probes/divided-power-commring-speedup-probe.witness.json (35/35 assertions, 0 float64, 80-dps parity; PR #10829).",
    },
  ],
});
