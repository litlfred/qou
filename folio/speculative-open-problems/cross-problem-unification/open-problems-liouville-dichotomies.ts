import { remark } from "../../schema/builders";

export default remark({
  label: "rem:open-problems-liouville-dichotomies",
  title: "The Riemann hypothesis and P versus NP as algebraic-versus-transcendental dichotomies",
  lean: {
    ref: "qou:QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies",
    validation: "leanok",
  },
  uses: [
    "rem:lacunary-qseries-logical-bridge",
    "rem:millennium-unification",
  ],
  cites: [
    "davismatiyasevichrobinson1976",
    "shubsmale1995",
    "phillipsonrojas2010",
    "baezduarte2005",
    "burgisser2009",
  ],
  tags: ["tier:speculative", "riemann-hypothesis", "P-vs-NP", "liouville", "transcendence", "encoding"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-04",
      body: "Added by owner tap (card 'Add the remark as drafted', 2026-12-04 21:32Z). Lean: QOU.Core.DigitTower (any comm ring), Bridges/Liouville/DigitTowerValue and OpenProblemDichotomies. DMRCriterion is a named hypothesis; ClockedSATForm's explicit TM2 enumeration is not built.",
    },
    {
      kind: "note",
      date: "2026-12-04",
      body: "q-side, internal NS and natural-growth paragraphs added by owner tap (card 'Add all three paragraphs', 2026-12-04 22:58Z). Lean: QOU.Core.OpenProblemQSeries, Bridges/Liouville/NavierStokesDichotomy, Bridges/Periods/BaezDuarte, MathlibExt/AlgebraicComplexity, QOU.Core.TauComplexity.",
    },
  ],
});
