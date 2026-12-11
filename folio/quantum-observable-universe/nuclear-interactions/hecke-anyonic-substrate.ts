import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:hecke-anyonic-aether",
  renamedFrom: ["conj:hecke-anyonic-substrate"],
  title:
    "Iwahori–Hecke algebra is the anyon algebra: every QOU particle is anyonic before observation",
  lean: { ref: "qou:QOU.BraidsAndKnots.HeckeAnyonicSubstrate", validation: "stub" },
  uses: [
    "def:hecke-normal-form",
    "def:observation",
  ],
  cites: [
    "kassel1995",
    "kitaev2006",
    "nayak2008",
    "khovanovlauda2009",
  ],
  tags: [
    "tier:S",
    "anyon",
    "braid-group",
    "hecke-algebra",
    "topological-statistics",
    "observation-frame",
    "closure-tier-b",
    "phase-2-sprint-2-followup-discharge",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN (self-documented) + UNDERDEFINED. Fields carry only a braid action and the Hecke quadratic, so any H_n(q) instantiates it. \"The entire particle spectrum\" has no definition to be exhausted.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
