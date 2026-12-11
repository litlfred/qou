import { remark } from "../../schema/builders";

export default remark({
  label: "rem:colour-tower-ladder",
  interprets: "rem:markov-trace-inductive-limit",
  title: "Three-term recurrences in the colour, continued fractions and ladder networks",
  lean: { ref: "qou:MathlibExt.Electrical.Ladder.ladder_step_starMesh" },
  uses: ["rem:markov-trace-inductive-limit"],
  cites: ["wenzl1988", "garoufalidis-le-2005", "koekoek-lesky-swarttouw2010"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/mtower/f6b_colour_tower_probe.py",
    witness: "computations/probes/mtower/f6b-colour-tower-probe.witness.json",
    status: "experimental",
  },
  tags: ["jones-wenzl", "coloured-jones", "electrical-network", "continued-fraction"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Owner request 2026-11-30 (\"can we lean prove and show in paper -- it is explanatory\"). Lean: `MathlibExt/Electrical/LadderContinuedFraction.lean` (`ratio_step`, `ladder_step_starMesh`, `ladder_mobius`, `qIntBal_three_term`, `unknot_series_nonneg`, `q_fixed_point`). Probe: `computations/probes/mtower/f6b_colour_tower_probe.py` (epic qou-mtwr, F6b). The recurrence order of the nucleon colour towers is not determined; only order-two recurrences are claimed. Whether those recurrences are of little q-Jacobi or q-Bessel type is an open question (owner, 2026-11-30).",
    },
  ],
});
