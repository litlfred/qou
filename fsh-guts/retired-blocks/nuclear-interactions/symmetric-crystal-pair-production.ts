import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:symmetric-crystal-pair-production",
  title:
    "Type-B folding forces matter/antimatter to be created in conjugate-operator pairs",
  lean: { ref: "qou:QOU.BraidsAndKnots.SymmetricCrystalPairProduction", validation: "stub" },
  uses: [
    "conj:crystal-graph-realization",
    "def:cemetery-group",
  ],
  cites: [
    "kashiwara1991",
    "lecouvey2007",
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "tier:S",
    "symmetric-crystal",
    "type-b-folding",
    "bar-involution",
    "pair-production",
    "chirality",
    "cpt",
    "computational-shortcut",
  ],
  authorNotes: [
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE + VACUOUS-LEAN. Field `bar_invariant`: \"every GS normal form T_w is bar-invariant\" is false: bar(T_s) = T_s⁻¹ ≠ T_s for q ≠ ±1 (only the KL basis C_w is bar-invariant). Lean leaves `barInvolution` free, so `id` satisfies it. Also folding sl_n (rank n−1) gives type B/C of rank ⌊n/2⌋, not so_{2n+1} (rank n).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
