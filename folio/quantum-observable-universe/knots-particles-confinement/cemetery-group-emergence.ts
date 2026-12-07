import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cemetery-group-emergence",
  title:
    "Cemetery group as the kernel of the observation functor",
  lean: { ref: "qou:QOU.BraidsAndKnots.CemeteryGroupEmergence", validation: "stub" },
  uses: [
    "def:cemetery-group",
    "conj:crystal-graph-realization",
    "conj:gs-spectral-sum-finite",
  ],
  cites: [
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "tier:S",
    "cemetery-group",
    "decoupling",
    "homological-filter",
    "kill-switch",
    "computational-shortcut",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN, depends on a false upstream. Fields `inCemetery`, `tauImage` are free; `inCemetery := fun _ => False` satisfies the class. Upstream crystal-graph-realization is false as stated.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
