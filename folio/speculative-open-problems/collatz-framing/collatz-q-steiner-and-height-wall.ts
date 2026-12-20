import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-q-steiner-and-height-wall",
  title: "Laurent cycle classification versus the classical $q = 1$ balanced Steiner band",
  interprets: "conj:q-collatz",
  lean: {
    ref: "qou:QOU.Observations.collatz_cycle_classification",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.Observations.collatz_cycle_classification (laurent_cycle_classification; bean qou-4ocd, PR #8846), collatz_period4 (bean qcz8), collatz_one_odd_family (genNoCycle_of_lead, genNoCycle_of_nondiv; bean qcz19), and collatz_general_word (height_criterion_vacuous_below_threshold, cycle_regime_is_below_threshold; audit 2026-07-18-collatz-no-cycles-multiplicative-shadow-gap.md).",
    },
  ],
  uses: [
    "conj:q-collatz",
    "rem:collatz-eisenstein-backward-tree",
    "quantum-observable-universe:prop:balanced-holonomy-exclusion",
  ],
  cites: ["lagarias2010"],
  tags: ["collatz", "cycle-classification", "steiner-cycles", "archimedean-height", "rung-1a"],
});
