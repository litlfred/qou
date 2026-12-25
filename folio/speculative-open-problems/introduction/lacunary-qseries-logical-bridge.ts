import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lacunary-qseries-logical-bridge",
  title: "Arithmetical quantifier classes as lacunary $q$-series rationality dichotomies",
  lean: {
    ref: "qou:QOU.Core.OpenProblemQSeries",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.Core.DigitTower, QOU.Core.OpenProblemChecks, QOU.Core.OpenProblemQSeries (isRational_iff_eventuallyZero, dmr_iff_not_isRational), and QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies directly at Rung 0 to feed Rungs 1a, 1b, 2a, and 3b.",
    },
  ],
  uses: [
    "rem:graded-godel-consistency-reflection",
  ],
  cites: ["davismatiyasevichrobinson1976"],
  tags: ["digit-tower", "q-series", "arithmetical-hierarchy", "liouville", "rung-0"],
});
