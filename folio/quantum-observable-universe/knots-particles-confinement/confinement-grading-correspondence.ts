import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:confinement-grading-correspondence",
  title:
    "Confinement levels coincide with KLR $\\mathbb{Z}$-grading shifts",
  lean: { ref: "qou:QOU.BraidsAndKnots.ConfinementGradingCorrespondence", validation: "stub" },
  uses: ["conj:crystal-graph-realization"],
  cites: [
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "tier:E",
    "confinement",
    "klr",
    "grading",
    "filtration",
    "computational-shortcut",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN, depends on a false upstream. `confLevel`, `klrTopDegree` free fields; `:= 0, 0` satisfies it. Evidence cited is empirical (k ≤ 7).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
