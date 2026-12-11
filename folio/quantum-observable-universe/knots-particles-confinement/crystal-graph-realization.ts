import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:crystal-graph-realization",
  title:
    "Hecke normal forms realise crystal highest-weight vectors",
  lean: { ref: "qou:BraidKnotOctonion.CrystalGraphRealization", validation: "stub" },
  uses: [
    "def:hecke-normal-form",
  ],
  cites: [
    "brundankleshchev2009",
    "kashiwara1991",
    "lecouvey2007",
  ],
  tags: [
    "tier:S",
    "crystal-graph",
    "kashiwara-operator",
    "highest-weight",
    "klr",
    "computational-shortcut",
    "audit-flag-13a",
  ],
  authorNotes: [
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (as stated). Brundan–Kleshchev matches *indecomposable projectives* (p(n) of them at generic q) with crystal vertices, not the n! basis elements T_w (n = 3: 6 ≠ 3). And \"ẽ_i T_w = 0 for all i\" makes every vertex highest weight, but B(Λ₀) has exactly one highest-weight vertex (∅).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-conjecture-carriers-round-two.lean` (`C1`) inhabits `QOU.BraidKnot.CrystalGraphRealization` on `PUnit` with `raising := fun _ _ => none`.",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
